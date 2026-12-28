//! Stage 2: file contents at any point, partial (hunk / line) staging, file history,
//! blame, per-commit change counts and comparisons between two points.

use crate::git::{self, run, Commit, DiffSource, FileChange, WORKDIR};
use base64::Engine as _;
use serde::{Deserialize, Serialize};
use sha2::{Digest, Sha256};
use std::path::Path;

/// Runs git and returns raw stdout bytes (file contents may not be UTF-8).
pub(crate) fn run_bytes(dir: &Path, args: &[&str]) -> Option<Vec<u8>> {
    let output = crate::read_jobs::run_bytes(git::git_command(dir, args), 64 * 1024 * 1024, None);
    output.ok.then_some(output.stdout)
}

/// Contents of `file` at `rev`: a commit sha, ":" for the index (staging area), or WORKDIR.
pub fn contents(dir: &Path, rev: &str, file: &str) -> Option<Vec<u8>> {
    if rev == WORKDIR {
        return std::fs::read(dir.join(file)).ok();
    }
    let spec = if rev == ":" { format!(":{file}") } else { format!("{rev}:{file}") };
    run_bytes(dir, &["show", &spec])
}

/// Automatic previews are bounded before bytes cross the desktop bridge.
pub const PREVIEW_MAX: usize = 2 * 1024 * 1024;
pub const LARGE_PREVIEW_MAX: usize = 20 * 1024 * 1024;

#[derive(Debug, Default, PartialEq)]
enum PreviewBytes {
    #[default]
    Missing,
    Ready(Vec<u8>),
    TooLarge(u64),
}

impl PreviewBytes {
    fn size(&self) -> Option<u64> {
        match self {
            Self::Ready(bytes) => Some(bytes.len() as u64),
            Self::TooLarge(size) => Some(*size),
            Self::Missing => None,
        }
    }

    fn checked(self, missing: &str, too_large: &str) -> Result<Vec<u8>, String> {
        match self {
            Self::Ready(bytes) => Ok(bytes),
            Self::Missing => Err(missing.into()),
            Self::TooLarge(_) => Err(too_large.into()),
        }
    }
}

fn preview_contents(dir: &Path, rev: &str, file: &str, limit: usize) -> PreviewBytes {
    use std::io::Read;
    if rev == WORKDIR {
        let Ok(input) = std::fs::File::open(dir.join(file)) else { return PreviewBytes::Missing };
        let size = input.metadata().map(|m| m.len()).unwrap_or_default();
        if size > limit as u64 { return PreviewBytes::TooLarge(size); }
        let mut bytes = Vec::new();
        if input.take(limit as u64 + 1).read_to_end(&mut bytes).is_err() { return PreviewBytes::Missing; }
        return if bytes.len() > limit { PreviewBytes::TooLarge(bytes.len() as u64) } else { PreviewBytes::Ready(bytes) };
    }
    let spec = blob_spec(rev, file);
    let size = run(dir, &["cat-file", "-s", &spec]);
    let Ok(size) = size.stdout.trim().parse::<u64>() else { return PreviewBytes::Missing };
    if size > limit as u64 { return PreviewBytes::TooLarge(size); }
    let mut command = git::git_cmd(dir); command.args(["show", &spec]);
    let output = crate::read_jobs::run_bytes(command, limit, None);
    if output.ok { PreviewBytes::Ready(output.stdout) }
    else if String::from_utf8_lossy(&output.stderr).contains("budget") { PreviewBytes::TooLarge(size) }
    else { PreviewBytes::Missing }
}

/// How Git names `file` at `rev`: a commit, or ":" for the index.
fn blob_spec(rev: &str, file: &str) -> String {
    if rev == ":" { format!(":{file}") } else { format!("{rev}:{file}") }
}

/// Both sides of a diff, as [`preview_contents`] reads them, with the sides stored in Git read by
/// one `git cat-file --batch` instead of a `cat-file -s` and a `show` each (four Git processes for
/// a commit's file, two for an unstaged one). `old` is `None` when there is no old side.
fn preview_sides(dir: &Path, old: Option<(&str, &str)>, new: (&str, &str), limit: usize) -> (PreviewBytes, PreviewBytes) {
    // One deadline for the batch and any fallback after it, as a single read had: a stalled
    // batch leaves the fallback no fresh time of its own.
    if !crate::read_jobs::has_context() {
        return crate::read_jobs::scope(None, || preview_sides(dir, old, new, limit));
    }
    let spec = |(rev, file): (&str, &str)| (rev != WORKDIR).then(|| blob_spec(rev, file));
    let wanted: Vec<String> = old.and_then(spec).into_iter().chain(spec(new)).collect();
    let mut batch = preview_batch(dir, &wanted, limit).map(Vec::into_iter);
    let mut side = |side: Option<(&str, &str)>| match side {
        None => PreviewBytes::Missing,
        Some((rev, file)) => match batch.as_mut().filter(|_| rev != WORKDIR) {
            Some(answers) => answers.next().unwrap_or_default(),
            None => preview_contents(dir, rev, file, limit),
        },
    };
    let old = side(old);
    (old, side(Some(new)))
}

/// The blobs named by `specs`, from one `git cat-file --batch-command` that first gives every
/// side's type and size and is then asked for the contents of those within `limit`, so Git never
/// reads the contents of a larger one. `None` whenever its answer could differ from reading each
/// the usual way, which the caller then does: a name the line-based input can't carry, an object
/// larger than `limit` or that isn't a blob (a folder), an ambiguous name, or a failed read. A
/// name the commit doesn't have is `Missing`, as before. Run with the configured Git, which also
/// reads the contents when they are read one side at a time.
fn preview_batch(dir: &Path, specs: &[String], limit: usize) -> Option<Vec<PreviewBytes>> {
    if specs.is_empty() || specs.iter().any(|spec| spec.contains(['\n', '\r', '\0'])) { return None; }
    let answers = std::sync::Arc::new(std::sync::Mutex::new(None));
    let (found, specs, limit_each) = (answers.clone(), specs.to_vec(), limit);
    let talk: crate::read_jobs::Talk = Box::new(move |stdin, stdout| {
        // Room for every side at its limit, and its header, which for a missing side repeats its name.
        let names: usize = specs.iter().map(String::len).sum();
        let stdout = std::io::BufReader::new(std::io::Read::take(stdout, (names + specs.len() * (limit_each + 256)) as u64));
        *found.lock().unwrap_or_else(|error| error.into_inner()) = batch_answers(stdin, stdout, &specs, limit_each);
    });
    let mut command = git::git_cmd(dir);
    command.args(["cat-file", "--batch-command"]);
    if !crate::read_jobs::run_talking(command, talk).ok { return None; }
    let answers = answers.lock().unwrap_or_else(|error| error.into_inner()).take();
    answers
}

/// The conversation [`preview_batch`] has with `cat-file --batch-command`.
fn batch_answers(mut input: impl std::io::Write, mut output: impl std::io::BufRead, specs: &[String], limit: usize) -> Option<Vec<PreviewBytes>> {
    fn header(output: &mut impl std::io::BufRead) -> Option<String> { let mut line = String::new(); output.read_line(&mut line).ok()?; line.strip_suffix('\n').map(str::to_owned) }
    // "<object id> <type> <size>" for each, or "<name> missing".
    // One request at a time: a long name echoed back as missing can't fill Git's output while
    // the next request waits to be read.
    let mut found = Vec::with_capacity(specs.len());
    for spec in specs {
        writeln!(input, "info {spec}").ok()?;
        input.flush().ok()?;
        let line = header(&mut output)?;
        if line.strip_suffix(" missing") == Some(spec.as_str()) {
            found.push(None);
            continue;
        }
        let mut fields = line.splitn(3, ' ');
        let (id, kind, size) = (fields.next()?.to_owned(), fields.next()?, fields.next()?.parse::<usize>().ok()?);
        if kind != "blob" || size > limit { return None; }
        found.push(Some((id, size)));
    }
    for (id, _) in found.iter().flatten() { writeln!(input, "contents {id}").ok()?; }
    drop(input);
    let mut sides = Vec::with_capacity(found.len());
    for side in found {
        let Some((id, size)) = side else { sides.push(PreviewBytes::Missing); continue };
        if header(&mut output)? != format!("{id} blob {size}") { return None; }
        let mut bytes = vec![0; size + 1];
        output.read_exact(&mut bytes).ok()?;
        if bytes.pop() != Some(b'\n') { return None; }
        sides.push(PreviewBytes::Ready(bytes));
    }
    let mut rest = Vec::new();
    std::io::Read::read_to_end(&mut output, &mut rest).ok()?;
    rest.is_empty().then_some(sides)
}

#[derive(Serialize)]
pub struct LfsFilePreview {
    pub oid: String,
    pub previous_oid: Option<String>,
    pub object_size: u64,
    pub cached: Option<bool>,
    pub matching_worktree_pointer: bool,
    pub restore_eligible: bool,
    pub source_revision: String,
    pub source_path: String,
}

/// Which kind of picture a change is, when [`FileVersions::image_kind`] is set.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Serialize)]
pub enum ImageKind {
    /// A bitmap format (png, jpeg, gif, bmp, webp, ico): the bytes are the pixels.
    Raster,
    /// An SVG scene: the bytes stay text, and can also be rendered to pixels.
    Vector,
}

#[derive(Serialize, Default)]
pub struct FileVersions {
    pub original_path: Option<String>,
    pub new_token: Option<String>,
    pub too_large: bool,
    pub preview_limit: usize,
    pub old_size: Option<u64>,
    pub new_size: Option<u64>,
    pub lfs: Option<LfsFilePreview>,
    pub worktree_copy: bool,
    pub old: Option<String>,
    pub new: Option<String>,
    pub binary: bool,
    /// Image previews as data URLs (before / after) when the file is a picture.
    pub old_image: Option<String>,
    pub new_image: Option<String>,
    /// Whether the file is a picture and of which kind. Set whenever [`Self::old_image`] or
    /// [`Self::new_image`] is; SVG files carry it too and keep their text comparison.
    pub image_kind: Option<ImageKind>,
    pub encoding: String,
    /// The working-folder copy can be edited and saved.
    pub editable: bool,
    pub lockable: bool,
    pub decoding_loss: bool,
    /// Git converts the tracked worktree side to LF before comparing it with the index.
    #[serde(skip)]
    pub normalize_worktree_crlf: bool,
    /// Compare decoded source in the editor. Git's byte-oriented hunks cannot
    /// describe a UTF-16 SVG or safely stage individual lines from it.
    #[serde(skip)]
    pub decoded_comparison: bool,
}

fn normalizes_worktree_crlf(dir: &Path, path: &str) -> bool {
    let out = git::run(dir, &["--literal-pathspecs", "ls-files", "--eol", "-z", "--", path]);
    let Some((info, _)) = out.stdout.split_once('\t').filter(|_| out.ok) else { return false };
    let mut fields = info.split_whitespace();
    let Some(("i/lf" | "i/none", "w/crlf" | "w/mixed")) = fields.next().zip(fields.next()) else { return false };
    let Some(attr) = fields.next().and_then(|field| field.strip_prefix("attr/")) else { return false };
    match attr {
        "-text" => false,
        "text" | "text=auto" => true,
        "" => {
            let config = git::run(dir, &["config", "--get", "core.autocrlf"]);
            matches!(config.stdout.trim().to_ascii_lowercase().as_str(), "true" | "yes" | "on" | "1" | "input")
        }
        _ => attr.starts_with("eol="),
    }
}

// SVG is XML: the normal content check and the text diff handle it, and `versions_with_limit`
// additionally sends its sides as image data, so pictures can be compared as pixels as well.
const IMAGE_TYPES: [(&str, &str); 7] = [
    ("png", "image/png"),
    ("jpg", "image/jpeg"),
    ("jpeg", "image/jpeg"),
    ("gif", "image/gif"),
    ("bmp", "image/bmp"),
    ("webp", "image/webp"),
    ("ico", "image/x-icon"),
];

/// A file is binary by libgit2's rules:
/// look at the first 8000 bytes; a UTF-16 / UTF-32 byte-order mark means binary; a UTF-8 one is
/// skipped; a NUL byte means binary; otherwise binary when (printable >> 7) < non-printable.
/// TAB, LF, VT and CR count as neither; BS, FF and ESC count as printable.
pub fn is_binary(data: &[u8]) -> bool {
    use crate::metrics::{BINARY_CHECK_BYTES, BINARY_PRINTABLE_SHIFT};
    let data = &data[..data.len().min(BINARY_CHECK_BYTES)];
    let mut start = 0;
    if data.len() > 1 {
        match data {
            [0xEF, 0xBB, 0xBF, ..] => start = 3,                    // UTF-8: still text
            [0xFE, 0xFF, ..] | [0xFF, 0xFE, ..] => return true,      // UTF-16 (and UTF-32 LE)
            [0x00, 0x00, 0xFE, 0xFF, ..] => return true,             // UTF-32 BE
            _ => {}
        }
    }
    let (mut printable, mut nonprintable) = (0u32, 0u32);
    for &b in &data[start..] {
        match b {
            0 => return true,
            8 | 12 | 27 => printable += 1,
            9 | 10 | 11 | 13 => {} // TAB, LF, VT and CR are neutral.
            0x7f => nonprintable += 1,
            b if b < 0x20 => nonprintable += 1,
            _ => printable += 1,
        }
    }
    (printable >> BINARY_PRINTABLE_SHIFT) < nonprintable
}

fn mime_of(file: &str) -> Option<&'static str> {
    let ext = Path::new(file).extension()?.to_str()?;
    IMAGE_TYPES.iter().find(|(e, _)| e.eq_ignore_ascii_case(ext)).map(|(_, m)| *m)
}

/// The two sides ("before" and "after") of a file for a diff source.
pub fn sides(src: &DiffSource, parent: Option<&str>) -> (Option<String>, String) {
    match src {
        DiffSource::Unstaged => (Some(":".into()), WORKDIR.into()),
        DiffSource::Staged => (Some("HEAD".into()), ":".into()),
        DiffSource::Commit(sha) => (parent.map(|p| p.to_string()), sha.clone()),
        DiffSource::Range(a, b) => (Some(a.clone()), b.clone()),
    }
}

#[cfg(test)]
pub fn versions(dir: &Path, src: &DiffSource, file: &str, parent: Option<&str>, untracked: bool) -> FileVersions {
    versions_with_limit(dir, src, file, parent, untracked, false)
}

pub fn versions_with_limit(dir: &Path, src: &DiffSource, file: &str, parent: Option<&str>, untracked: bool, allow_large: bool) -> FileVersions {
    let limit = if allow_large { LARGE_PREVIEW_MAX } else { PREVIEW_MAX };
    let (old_rev, new_rev) = sides(src, parent);
    let original = if untracked { file.to_owned() } else { git::rename_source(dir, src, file, parent) };
    let original_path = (original != file).then(|| original.clone());
    let old_side = old_rev.as_deref().filter(|_| !untracked).map(|rev| (rev, original.as_str()));
    let (old, new) = preview_sides(dir, old_side, (&new_rev, file), limit);
    let lockable = new_rev == WORKDIR && crate::manage::lfs_lockable(dir, file).unwrap_or(false);
    let mut v = FileVersions {
        original_path,
        old_size: old.size(),
        new_size: new.size(),
        worktree_copy: if new_rev == WORKDIR { new.size().is_some() } else { repo_file(dir, file).is_ok_and(|path| path.is_file()) },
        too_large: matches!(old, PreviewBytes::TooLarge(_)) || matches!(new, PreviewBytes::TooLarge(_)),
        preview_limit: limit,
        encoding: "UTF-8".into(),
        editable: new_rev == WORKDIR,
        lockable,
        ..Default::default()
    };
    let old = match old { PreviewBytes::Ready(bytes) => Some(bytes), _ => None };
    let new = match new { PreviewBytes::Ready(bytes) => Some(bytes), _ => None };
    let old_pointer = old.as_deref().and_then(crate::lfs_preview::parse);
    let new_pointer = new.as_deref().and_then(crate::lfs_preview::parse);
    if let Some(pointer) = new_pointer.as_ref().or(old_pointer.as_ref()) {
        let (source_revision, source_path) = if new_pointer.is_some() {
            (new_rev.as_str(), file)
        } else {
            (old_rev.as_deref().unwrap_or("HEAD"), original.as_str())
        };
        let cached = crate::lfs_preview::cached(dir, pointer);
        let matching_worktree_pointer = crate::lfs_preview::working_pointer(dir, file).as_ref() == Some(pointer);
        v.lfs = Some(LfsFilePreview {
            oid: pointer.oid.clone(),
            previous_oid: old_pointer.as_ref().filter(|old| old.oid != pointer.oid).map(|old| old.oid.clone()),
            object_size: pointer.size,
            cached,
            matching_worktree_pointer,
            restore_eligible: cached == Some(true) && matching_worktree_pointer
                && crate::lfs_preview::restore_target(dir, file, &pointer.oid).is_ok(),
            source_revision: source_revision.into(),
            source_path: source_path.into(),
        });
    }
    if v.too_large {
        v.editable = false;
        return v;
    }
    if new_pointer.is_some() || (new.is_none() && old_pointer.is_some()) {
        v.binary = true;
        v.editable = false;
        return v;
    }
    let old = old.filter(|_| old_pointer.is_none());
    if new_rev == WORKDIR { v.new_token = Some(content_token(new.as_deref())); }
    let svg = Path::new(file).extension().is_some_and(|ext| ext.eq_ignore_ascii_case("svg"));
    if let Some(mime) = mime_of(file) {
        let enc = |b: &Vec<u8>| format!("data:{mime};base64,{}", base64::engine::general_purpose::STANDARD.encode(b));
        v.old_image = old.as_ref().map(enc);
        v.new_image = new.as_ref().map(enc);
        v.image_kind = Some(ImageKind::Raster);
        v.binary = true;
        v.editable = false;
        return v;
    }
    if svg {
        // The sides keep their text comparison below; the data URLs carry the raw bytes,
        // so a picture view can render them (a UTF-16 side only decodes with its BOM kept).
        let enc = |b: &Vec<u8>| format!("data:image/svg+xml;base64,{}", base64::engine::general_purpose::STANDARD.encode(b));
        v.old_image = old.as_ref().map(enc);
        v.new_image = new.as_ref().map(enc);
        v.image_kind = Some(ImageKind::Vector);
    }
    // Repo-Specific > Encoding (UTF-16 files contain zero bytes, so they aren't treated as binary then).
    let enc = crate::prefs::encoding_for(dir);
    v.encoding=new.as_deref().and_then(encoding_rs::Encoding::for_bom).map(|(encoding,_)|encoding).or(enc).unwrap_or(encoding_rs::UTF_8).name().to_owned();
    let utf16 = enc.map(|e| e == encoding_rs::UTF_16LE || e == encoding_rs::UTF_16BE).unwrap_or(false);
    let svg_utf16 = |bytes: &[u8]| svg && encoding_rs::Encoding::for_bom(bytes)
        .is_some_and(|(bom, _)| bom == encoding_rs::UTF_16LE || bom == encoding_rs::UTF_16BE);
    let sides = [old.as_deref(), new.as_deref()];
    if sides.iter().flatten().any(|bytes| !utf16 && !svg_utf16(bytes) && is_binary(bytes)) {
        v.binary = true;
        v.editable = false;
        return v;
    }
    let [old, new] = sides.map(|side| side.map(|bytes| crate::prefs::decode_preview(bytes, enc)));
    // BOMs can differ between revisions. Inspect decoded text for NULs and
    // malformed input before offering a text comparison.
    for (bytes, decoded) in sides.into_iter().zip([old.as_ref(), new.as_ref()]) {
        if bytes.is_some_and(svg_utf16) {
            if decoded.is_some_and(|(text, loss)| *loss || is_binary(text.as_bytes())) {
                v.binary = true;
                v.editable = false;
                return v;
            }
            v.decoded_comparison = true;
        }
    }
    v.decoding_loss=old.as_ref().is_some_and(|(_,loss)|*loss) || new.as_ref().is_some_and(|(_,loss)|*loss);
    v.editable &= !new.as_ref().is_some_and(|(_,loss)|*loss);
    v.old=old.map(|(text,_)|text);v.new=new.map(|(text,_)|text);
    v.normalize_worktree_crlf = new_rev == WORKDIR && !untracked
        && v.new.as_ref().is_some_and(|text| text.contains("\r\n"))
        && normalizes_worktree_crlf(dir, file);
    v
}

/// One hunk of a unified diff: its header line and body lines (each starting with ' ', '+', '-' or '\').
struct Hunk {
    header: String,
    lines: Vec<String>,
}

fn split_diff(text: &str) -> (String, Vec<Hunk>) {
    let mut head = String::new();
    let mut hunks: Vec<Hunk> = Vec::new();
    for line in text.split_inclusive('\n') {
        let l = line.strip_suffix('\n').unwrap_or(line);
        if l.starts_with("@@") {
            hunks.push(Hunk { header: l.to_string(), lines: Vec::new() });
        } else if let Some(h) = hunks.last_mut() {
            h.lines.push(l.to_string());
        } else {
            head.push_str(l);
            head.push('\n');
        }
    }
    (head, hunks)
}

/// Builds a patch with one hunk, optionally keeping only some of its changed lines.
/// `lines` are indexes into the hunk body. For a reverse patch (unstage / discard) the
/// roles of '+' and '-' swap, as in git's own line staging.
pub fn partial_patch(diff: &str, hunk: usize, lines: Option<&[usize]>, reverse: bool) -> Option<String> {
    if !git::diff_within_budget(diff) { return None; }
    if diff.lines().filter(|line| line.starts_with("diff --git ")).count() > 1 { return None; }
    let (head, hunks) = split_diff(diff);
    let h = hunks.get(hunk)?;
    // Turn a partial creation/deletion into an edit of the surviving
    // file. Content selections must not also change modes or undo a rename.
    let retained = |sign| h.lines.iter().enumerate()
        .any(|(i, l)| l.starts_with(sign) && lines.is_some_and(|ls| !ls.contains(&i)));
    let mut header = if !reverse && head.lines().any(|l| l.starts_with("deleted file mode ")) && retained('-') {
        let from = head.lines().find_map(|l| l.strip_prefix("--- "))?;
        let to = if let Some(path) = from.strip_prefix("a/") {
            format!("b/{path}")
        } else {
            format!("\"b/{}", from.strip_prefix("\"a/")?)
        };
        format!("--- {from}\n+++ {to}\n")
    } else if head.lines().any(|l| l.starts_with("old mode "))
        || reverse && (head.lines().any(|l| l.starts_with("rename to "))
            || head.lines().any(|l| l.starts_with("new file mode ")) && retained('+')) {
        let to = head.lines().find_map(|l| l.strip_prefix("+++ "))?;
        let from = if let Some(path) = to.strip_prefix("b/") {
            format!("a/{path}")
        } else {
            format!("\"a/{}", to.strip_prefix("\"b/")?)
        };
        format!("--- {from}\n+++ {to}\n")
    } else { head };
    let mut out = String::new();
    let mut previous_written = false;
    let mut converted = false;
    for (i, l) in h.lines.iter().enumerate() {
        // A no-newline marker belongs to the immediately preceding original line.
        // Dropped additions/deletions must not transfer their marker onto context.
        if l.starts_with('\\') {
            // A context line without LF cannot precede a newly selected
            // line. Refuse that selection instead of concatenating their bytes.
            if converted && h.lines[i+1..].iter().enumerate().any(|(offset, next)| {
                next.starts_with(if reverse { '-' } else { '+' })
                    && lines.is_some_and(|ls| ls.contains(&(i+1+offset)))
            }) { return None; }
            if previous_written { out.push_str(l); out.push('\n'); }
            continue;
        }
        let chosen = lines.map(|ls| ls.contains(&i)).unwrap_or(true);
        let (keep_sign, ctx_sign) = if reverse { ('-', '+') } else { ('+', '-') };
        converted = !chosen && l.starts_with(ctx_sign);
        if chosen || l.starts_with(' ') {
            out.push_str(l);
        } else if l.starts_with(ctx_sign) {
            // Not chosen: the line stays as it is on the side the patch is applied to.
            out.push(' ');
            out.push_str(&l[1..]);
        } else if l.starts_with(keep_sign) {
            previous_written = false;
            continue; // not chosen: leave this addition out
        } else {
            out.push_str(l);
        }
        out.push('\n');
        previous_written = true;
    }
    // Git locates a hunk using the destination range. Earlier hunks in
    // this diff are absent, so both sides start at the preimage offset.
    let (ranges, suffix) = h.header.strip_prefix("@@ -")?.split_once(" @@")?;
    let (old, new) = ranges.split_once(" +")?;
    let source = if reverse { new } else { old };
    let (start, count) = source.split_once(',').unwrap_or((source, "1"));
    let offset = start.parse::<usize>().ok()?.checked_sub(usize::from(count != "0"))?;
    let old_count = out.lines().filter(|l| l.starts_with([' ', '-'])).count();
    let new_count = out.lines().filter(|l| l.starts_with([' ', '+'])).count();
    let old_start = offset.checked_add(usize::from(old_count != 0))?;
    let new_start = offset.checked_add(usize::from(new_count != 0))?;
    header.push_str(&format!("@@ -{old_start},{old_count} +{new_start},{new_count} @@{suffix}\n"));
    header.push_str(&out);
    Some(header)
}

#[derive(Clone, Copy, Debug, PartialEq, serde::Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum PatchOp {
    Stage,
    Unstage,
    Discard,
}

/// Stage, unstage or discard one hunk (or chosen lines of it). Returns the patch that was
/// applied and how, so it can be undone.
/// Apply part of the diff `expected`, which was made with `options`, once it is checked to be
/// the file's diff still.
#[allow(clippy::too_many_arguments)]
pub fn apply_part_checked(dir: &Path, file: &str, untracked: bool, op: PatchOp, hunk: usize, lines: Option<&[usize]>, expected: &[git::DiffLine], options: &git::DiffOptions) -> Result<(String, bool, bool), String> {
    if !options.exact() {
        return Err(tr!("core-git-show-whitespace-changes-to-change-parts").into());
    }
    let src = if op == PatchOp::Unstage { DiffSource::Staged } else { DiffSource::Unstaged };
    if git::file_diff_with(dir, &src, file, untracked, None, options) != expected {
        return Err(tr!("core-system-the-displayed-diff-has-changed-refresh").into());
    }
    apply_part_with(dir, file, untracked, op, hunk, lines, options)
}

pub fn apply_part(dir: &Path, file: &str, untracked: bool, op: PatchOp, hunk: usize, lines: Option<&[usize]>) -> Result<(String, bool, bool), String> {
    apply_part_with(dir, file, untracked, op, hunk, lines, &git::DiffOptions::default())
}

/// [`apply_part`] of the diff made with `options`, whose hunks `hunk` counts.
fn apply_part_with(dir: &Path, file: &str, untracked: bool, op: PatchOp, hunk: usize, lines: Option<&[usize]>, options: &git::DiffOptions) -> Result<(String, bool, bool), String> {
    if untracked && std::fs::read(dir.join(file)).is_ok_and(|bytes| std::str::from_utf8(&bytes).is_err()) {
        return Err(tr!("core-system-partial-staging-requires-utf-8-text").into());
    }
    let diff = if untracked {
        // Intent-to-add is only needed to generate the patch. Never touch the real
        // index until a selected patch is successfully staged.
        let folder = tempfile::tempdir().map_err(|e| e.to_string())?;
        let index = folder.path().join("index");
        // Attributes can come from a staged .gitattributes missing from
        // the working tree. Preserve that fallback, including linked worktrees.
        let active = git::run(dir, &["rev-parse", "--path-format=absolute", "--git-path", "index"]);
        if !active.ok { return Err(active.message()); }
        match std::fs::copy(active.stdout.trim_end_matches(['\r','\n']), &index) {
            Ok(_) => {}
            Err(error) if error.kind() == std::io::ErrorKind::NotFound => {}
            Err(error) => return Err(error.to_string()),
        }
        let index = index.to_str().ok_or(tr!("core-system-the-temporary-index-path-is-not"))?;
        let env = [("GIT_INDEX_FILE", index)];
        let added = git::run_env(dir, &["--literal-pathspecs", "add", "-N", "--", file], &env);
        if !added.ok { return Err(added.message()); }
        let result = git::run_env(dir, &["--literal-pathspecs", "diff", "--no-ext-diff", "--no-textconv", "--no-color", "--src-prefix=a/", "--dst-prefix=b/", "--", file], &env);
        if !result.ok { return Err(result.message()); }
        result.stdout
    } else {
        let src = if op == PatchOp::Unstage { DiffSource::Staged } else { DiffSource::Unstaged };
        git::diff_text_checked_with(dir, &src, file, None, options)?
    };
    let reverse = op != PatchOp::Stage;
    let patch = partial_patch(&diff, hunk, lines, reverse).ok_or(tr!("core-system-that-change-is-no-longer-there"))?;
    let cached = op != PatchOp::Discard;
    apply_patch(dir, &patch, cached, reverse)?;
    Ok((patch, cached, reverse))
}

/// Hunks are checked exactly:
/// match the complete preimage bytes at the hunk position, then splice the postimage
/// before checking the next hunk. Preserve CR and the presence/absence of final LF.
/// Reverse patches exchange old/new ranges and '+'/'-' lines.
pub fn check_hunks_exact(text: &str, patch: &str, reverse: bool) -> Result<(), String> {
    fn range(value: &str) -> Option<(i64, usize)> {
        let (start, count) = value.split_once(',').unwrap_or((value, "1"));
        let start = start.parse::<i64>().ok()?;
        let count = count.parse::<usize>().ok()?;
        (start >= 0).then_some((start, count))
    }
    fn remove_final_lf(lines: &mut [String]) {
        if let Some(last) = lines.last_mut() {
            if last.ends_with('\n') {
                last.pop();
            }
        }
    }

    let mut file: Vec<String> = text.split_inclusive('\n').map(str::to_owned).collect();
    let mut shift: i64 = 0;
    let mut lines = patch.split_inclusive('\n').peekable();
    while let Some(line) = lines.next() {
        let Some(rest) = line.strip_prefix("@@ -") else { continue };
        let (ranges, _) = rest.split_once(" @@").ok_or(tr!("core-system-invalid-hunk-header"))?;
        let (old, new) = ranges.split_once(" +").ok_or(tr!("core-system-invalid-hunk-header"))?;
        let old = range(old).ok_or(tr!("core-system-invalid-old-hunk-range"))?;
        let new = range(new).ok_or(tr!("core-system-invalid-new-hunk-range"))?;
        let (start, count) = if reverse { new } else { old };
        let (keep, gone) = if reverse { (b'+', b'-') } else { (b'-', b'+') };
        let mut pre: Vec<String> = Vec::new();
        let mut post: Vec<String> = Vec::new();
        let mut previous = b' ';
        while let Some(line) = lines.peek() {
            let Some(&sign) = line.as_bytes().first() else { break };
            if !matches!(sign, b' ' | b'+' | b'-' | b'\\') {
                break;
            }
            let line = lines.next().unwrap();
            if sign == b'\\' {
                // "\ No newline at end of file" belongs to the preceding side.
                if previous == b' ' || previous == keep {
                    remove_final_lf(&mut pre);
                }
                if previous == b' ' || previous == gone {
                    remove_final_lf(&mut post);
                }
                continue;
            }
            if sign == b' ' || sign == keep {
                pre.push(line[1..].to_owned());
            }
            if sign == b' ' || sign == gone {
                post.push(line[1..].to_owned());
            }
            previous = sign;
        }
        // A zero-length range inserts AFTER start; otherwise start is one-based.
        let position = if count == 0 { start } else { (start - 1).max(0) } + shift;
        if position < 0 {
            return Err(tr!("core-system-hunk-at-line-did-not-apply", start = start));
        }
        let at = position as usize;
        let end = at.checked_add(pre.len()).ok_or(tr!("core-system-hunk-range-overflow"))?;
        if file.get(at..end) != Some(pre.as_slice()) {
            return Err(tr!("core-system-hunk-at-line-did-not-apply", start = start));
        }
        let delta = post.len() as i64 - pre.len() as i64;
        file.splice(at..end, post);
        shift += delta;
    }
    Ok(())
}

/// Check the same representation Git compares, including checkout line-ending conversion.
pub(crate) fn check_worktree_hunk(dir: &Path, file: &str, patch: &str, reverse: bool) -> Result<(), String> {
    let mut text = match std::fs::read_to_string(repo_file(dir, file)?) {
        Ok(text) => text,
        Err(err) if err.kind() == std::io::ErrorKind::NotFound => String::new(),
        Err(err) => return Err(err.to_string()),
    };
    if text.contains("\r\n") && normalizes_worktree_crlf(dir, file) {
        text = text.replace("\r\n", "\n");
    }
    check_hunks_exact(&text, patch, reverse)
}

pub fn apply_patch(dir: &Path, patch: &str, cached: bool, reverse: bool) -> Result<(), String> {
    let mut args = vec!["apply", "--recount", "--whitespace=nowarn"];
    if cached {
        args.push("--cached");
    }
    if reverse {
        args.push("--reverse");
    }
    args.push("-");
    let output = crate::read_jobs::run_mutation(git::git_command(dir, &args), Some(patch.as_bytes().to_vec()));
    if output.ok { Ok(()) } else { Err(output.message()) }
}

fn with_head_index(dir: &Path, action: impl FnOnce(&Path, &str) -> git::GitOut) -> git::GitOut {
    let folder = match tempfile::tempdir() {
        Ok(folder) => folder,
        Err(error) => return git::GitOut::failed(&error.to_string()),
    };
    let index = folder.path().join("index");
    let Some(index) = index.to_str() else { return git::GitOut::failed(tr!("core-system-the-temporary-index-path-is-not")); };
    let result = git::run_env(dir, &["read-tree", "HEAD"], &[("GIT_INDEX_FILE", index)]);
    if result.ok { action(folder.path(), index) } else { result }
}

pub(crate) const RENAME_STASH_SUBJECT: &str = "GitCraft snapshot of selected rename";

pub(crate) const RENAME_BASE_SUBJECT: &str = "Staged rename before discard";

/// Capture a staged rename without asking Git to stash a deletion by path.
/// For discard, the staged rename is the base and only its working edit is saved.
pub(crate) fn stash_renamed_file(dir: &Path, original: &str, file: &str, keep_index: bool, message: &str) -> git::GitOut {
    let head = git::run(dir, &["rev-parse", "--verify", "HEAD"]);
    if !head.ok { return head; }
    let head = head.stdout.trim();
    if !keep_index {
        let path = dir.join(original);
        match path.symlink_metadata() {
            Err(error) if error.kind() == std::io::ErrorKind::NotFound => {}
            _ => return git::GitOut::failed(tr!("core-system-the-original-path-already-exists-move")),
        }
    }
    let snapshot = with_head_index(dir, |folder, index| {
        let env = [("GIT_INDEX_FILE", index)];
        let patch = folder.join("rename.patch");
        let Some(patch) = patch.to_str() else { return git::GitOut::failed(tr!("core-system-could-not-open-a-temporary-rename")); };
        let output = format!("--output={patch}");
        let cached = git::run(dir, &["--literal-pathspecs", "-c", "diff.noprefix=false", "diff", "--src-prefix=a/", "--dst-prefix=b/",
            "--cached", "--binary", "--no-renames", "--no-ext-diff", "--no-textconv", &output, head, "--", original, file]);
        if !cached.ok { return cached; }
        let patched = git::run_env(dir, &["apply", "--cached", "--whitespace=nowarn", patch], &env);
        if !patched.ok { return patched; }
        let stage = git::run_env(dir, &["write-tree"], &env);
        if !stage.ok { return stage; }
        let stage = stage.stdout.trim();
        let added = git::run_env(dir, &["--literal-pathspecs", "add", "-u", "--", file], &env);
        if !added.ok { return added; }
        let work = git::run_env(dir, &["write-tree"], &env);
        if !work.ok { return work; }
        let mut base = head;
        let staged_base;
        if keep_index {
            if work.stdout.trim() == stage {
                return git::GitOut::failed(tr!("core-system-there-are-no-unstaged-changes-to"));
            }
            staged_base = git::run(dir, &["commit-tree", "--no-gpg-sign", stage, "-p", head, "-m", RENAME_BASE_SUBJECT]);
            if !staged_base.ok { return staged_base; }
            base = staged_base.stdout.trim();
        }
        let saved_index = git::run(dir, &["commit-tree", "--no-gpg-sign", stage, "-p", base, "-m", "Index before selected rename operation"]);
        if !saved_index.ok { return saved_index; }
        let subject = if keep_index { message } else { RENAME_STASH_SUBJECT };
        git::run(dir, &["commit-tree", "--no-gpg-sign", work.stdout.trim(), "-p", base, "-p", saved_index.stdout.trim(), "-m", subject])
    });
    if !snapshot.ok { return snapshot; }
    let oid = snapshot.stdout.trim();
    let index = format!("{oid}^2");
    if !git::run(dir, &["--literal-pathspecs", "diff", "--quiet", "--cached", "--no-ext-diff", &index, "--", original, file]).ok
        || !git::run(dir, &["--literal-pathspecs", "diff", "--quiet", "--no-ext-diff", oid, "--", file]).ok
    {
        return git::GitOut::failed(tr!("core-system-the-rename-or-its-working-file"));
    }
    let saved = git::run(dir, &["stash", "store", "-m", message, oid]);
    if !saved.ok { return saved; }
    let restore = if keep_index {
        git::run(dir, &["--literal-pathspecs", "restore", "--worktree", "--", file])
    } else {
        git::run(dir, &["--literal-pathspecs", "restore", "--source", head, "--staged", "--worktree", "--", original, file])
    };
    if !restore.ok {
        return git::GitOut::failed(&tr!("core-system-git-kept-the-snapshot-in-stashes", message = restore.message()));
    }
    saved
}

/// A path-limited stash still copies the entire live index. Seed a
/// temporary index with only the selected entries and let Git clean up
/// the selected working files. Other staged files remain untouched.
pub(crate) fn stash_selected_files(dir: &Path, paths: &[String], stash: &[&str]) -> git::GitOut {
    let staged = git::run(dir, &["write-tree"]);
    if !staged.ok { return staged; }
    let staged = staged.stdout.trim();
    with_head_index(dir, |_, index| {
        let env = [("GIT_INDEX_FILE", index)];
        let mut reset = vec!["--literal-pathspecs", "reset", "-q", staged, "--"];
        reset.extend(paths.iter().map(String::as_str));
        let prepared = git::run_env(dir, &reset, &env);
        if !prepared.ok { return prepared; }
        let saved = git::run_env(dir, stash, &env);
        if !saved.ok { return saved; }
        if saved.stdout.lines().any(|line| line.trim() == crate::actions::STASH_NOTHING) {
            return git::GitOut::failed(tr!("core-git-no-local-changes-to-save"));
        }
        let mut verify = vec!["--literal-pathspecs", "diff", "--cached", "--quiet", "--no-ext-diff", staged, "--"];
        verify.extend(paths.iter().map(String::as_str));
        if !git::run(dir, &verify).ok {
            return git::GitOut::failed(tr!("core-git-selected-stash-index-changed"));
        }
        reset[3] = "HEAD";
        let cleaned = git::run(dir, &reset);
        if !cleaned.ok {
            return git::GitOut::failed(&tr!("core-system-git-kept-the-snapshot-in-stashes", message = cleaned.message()));
        }
        saved
    })
}

pub fn stash_untracked(dir: &Path, message: &str) -> git::GitOut {
    let untracked = git::run_limited(dir, &["ls-files", "--others", "--exclude-standard", "-z"], 8 * 1024 * 1024);
    if !untracked.ok { return untracked; }
    if untracked.stdout.is_empty() { return git::GitOut::failed(tr!("core-system-there-are-no-untracked-files-to")); }
    if untracked.stdout.contains('\u{fffd}') || !untracked.stdout.ends_with('\0') {
        return git::GitOut::failed(tr!("core-system-could-not-read-all-untracked-paths"));
    }
    let deleted = git::run_limited(dir, &["diff", "--cached", "--no-renames", "--name-only", "--diff-filter=D", "-z"], 8 * 1024 * 1024);
    if !deleted.ok { return deleted; }
    if !deleted.stdout.is_empty() {
        let paths = untracked.stdout.split_terminator('\0').collect::<std::collections::HashSet<_>>();
        let ancestors = paths.iter().flat_map(|path| path.match_indices('/').map(|(i, _)| &path[..i])).collect::<std::collections::HashSet<_>>();
        for path in deleted.stdout.split_terminator('\0') {
            if paths.contains(path) || ancestors.contains(path) || path.match_indices('/').any(|(i, _)| paths.contains(&path[..i])) {
                return git::GitOut::failed(tr!("core-system-an-untracked-file-overlaps-a-staged"));
            }
        }
    }
    with_head_index(dir, |folder, index| {
        let spec = folder.join("paths");
        if let Err(error) = std::fs::write(&spec, untracked.stdout.as_bytes()) { return git::GitOut::failed(&error.to_string()); }
        let pathspec = format!("--pathspec-from-file={}", spec.display());
        git::run_env(dir, &["--literal-pathspecs", "stash", "push", "--include-untracked", "-m", message, &pathspec, "--pathspec-file-nul"], &[("GIT_INDEX_FILE", index)])
    })
}

pub fn stash_hunk(dir: &Path, file: &str, hunk: usize, lines: Option<&[usize]>, expected: &[git::DiffLine], options: &git::DiffOptions) -> git::GitOut {
    if !options.exact() {
        return git::GitOut::failed(tr!("core-git-show-whitespace-changes-to-change-parts"));
    }
    if git::file_diff_with(dir, &DiffSource::Unstaged, file, false, None, options) != expected {
        return git::GitOut::failed(tr!("core-system-the-displayed-diff-changed-refresh-it"));
    }
    let diff = match git::diff_text_checked_with(dir, &DiffSource::Unstaged, file, None, options) {
        Ok(diff) => diff,
        Err(error) => return git::GitOut::failed(&error),
    };
    let (Some(forward), Some(reverse)) = (partial_patch(&diff, hunk, lines, false), partial_patch(&diff, hunk, lines, true)) else {
        return git::GitOut::failed(tr!("core-system-the-selected-hunk-is-unavailable"));
    };
    let run_input = |args: &[&str], index: Option<&str>, patch: &str| {
        let mut command = git::git_command(dir, args);
        if let Some(index) = index { command.env("GIT_INDEX_FILE", index); }
        crate::read_jobs::run_mutation(command, Some(patch.as_bytes().to_vec()))
    };
    let checked = run_input(&["apply", "--check", "--recount", "--reverse", "-"], None, &reverse);
    if !checked.ok { return checked; }
    let head = git::run(dir, &["rev-parse", "--verify", "HEAD"]);
    if !head.ok { return head; }
    let head = head.stdout.trim();
    let snapshot = with_head_index(dir, |_, index| {
        let base = git::run_env(dir, &["write-tree"], &[("GIT_INDEX_FILE", index)]);
        if !base.ok { return base; }
        let patched = run_input(&["apply", "--cached", "--recount", "--whitespace=nowarn", "-"], Some(index), &forward);
        if !patched.ok {
            return git::GitOut::failed(tr!("core-system-the-selected-change-overlaps-staged-changes"));
        }
        let tree = git::run_env(dir, &["write-tree"], &[("GIT_INDEX_FILE", index)]);
        if !tree.ok { return tree; }
        if tree.stdout == base.stdout { return git::GitOut::failed(tr!("core-system-no-changed-lines-were-selected")); }
        let index_commit = git::run(dir, &["commit-tree", base.stdout.trim(), "-p", head, "-m", "index for selected changes"]);
        if !index_commit.ok { return index_commit; }
        git::run(dir, &["commit-tree", tree.stdout.trim(), "-p", head, "-p", index_commit.stdout.trim(), "-m", "Selected changes"])
    });
    if !snapshot.ok { return snapshot; }
    if git::file_diff_with(dir, &DiffSource::Unstaged, file, false, None, options) != expected {
        return git::GitOut::failed(tr!("core-system-the-displayed-diff-changed-refresh-it"));
    }
    let message = format!("Selected changes in {file}");
    let saved = git::run(dir, &["stash", "store", "-m", &message, snapshot.stdout.trim()]);
    if !saved.ok { return saved; }
    match apply_patch(dir, &reverse, false, true) {
        Ok(()) => saved,
        Err(error) => git::GitOut::failed(&tr!("core-system-the-selection-was-saved-to-the", error = error)),
    }
}

/// Optimistic concurrency token for the exact bytes displayed by an editor.
pub fn content_token(bytes: Option<&[u8]>) -> String {
    use std::hash::{Hash, Hasher};
    let mut hash = std::collections::hash_map::DefaultHasher::new();
    bytes.hash(&mut hash);
    format!("{:016x}", hash.finish())
}

pub fn save_checked_mode(dir: &Path, file: &str, content: &str, expected: Option<&str>, utf8: bool) -> Result<(), String> {
    save_checked_token(dir, file, content, expected, utf8).map(|_| ())
}

/// [`save_checked_mode`], returning the content token of the exact bytes it wrote, so a later save can expect them
/// without reading the file again (which could pick up an edit made meanwhile by another program).
pub fn save_checked_token(dir: &Path, file: &str, content: &str, expected: Option<&str>, utf8: bool) -> Result<String, String> {
    save_formatted_token(dir, file, content, expected, SaveFormat { utf8_bom: utf8, ..Default::default() }, None)
}

#[derive(Clone, Copy, Default)]
pub struct SaveFormat {
    pub utf8_bom: bool,
    pub line_ending: Option<LineEnding>,
    /// Follow the file's EditorConfig: its line endings when `line_ending` is `None`, and its
    /// trailing whitespace and final line break.
    pub editorconfig: bool,
    /// Trim trailing whitespace where EditorConfig doesn't say.
    pub trim_whitespace: bool,
}

/// The text and format a save of `content` to `destination` writes, as `format` asks.
fn prepare_save<'a>(destination: &Path, content: &'a str, format: SaveFormat) -> (std::borrow::Cow<'a, str>, SaveFormat) {
    if !format.editorconfig && !format.trim_whitespace {
        return (std::borrow::Cow::Borrowed(content), format);
    }
    let config = if format.editorconfig { crate::editorconfig::EditorConfig::for_path(destination) } else { Default::default() };
    let trim = config.trim_trailing_whitespace.unwrap_or(format.trim_whitespace);
    let final_newline = config.insert_final_newline == Some(true);
    let line_ending = format.line_ending.or(config.end_of_line);
    let text = if line_ending.is_some() && content.contains('\r') && (trim || final_newline) {
        let normalized = content.replace("\r\n", "\n").replace('\r', "\n");
        std::borrow::Cow::Owned(crate::editorconfig::tidy(&normalized, trim, final_newline).into_owned())
    } else {
        crate::editorconfig::tidy(content, trim, final_newline)
    };
    (text, SaveFormat { line_ending, ..format })
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum LineEnding {
    Lf,
    Crlf,
}

#[derive(Debug)]
pub struct FormatPreview {
    pub configured_encoding: &'static str,
    pub original_encoding: &'static str,
    pub output_encoding: &'static str,
    pub original_lines: String,
    pub output_lines: String,
    pub original_bytes: usize,
    pub output_bytes: usize,
    pub output_token: String,
}

pub fn preview_save_format(dir: &Path, file: &str, content: &str, expected: Option<&str>, format: SaveFormat) -> Result<FormatPreview, String> {
    let (destination, destination_file) = format_destination(dir, file)?;
    validate_format_paths(dir, file, &destination_file, format)?;
    let before = match preview_contents(dir, WORKDIR, &destination_file, LARGE_PREVIEW_MAX) {
        PreviewBytes::Ready(bytes) => Some(bytes),
        PreviewBytes::Missing => None,
        PreviewBytes::TooLarge(_) => return Err(tr!("core-system-the-file-is-too-large-for").into()),
    };
    check_content_token(before.as_deref(), expected)?;
    let before = before.unwrap_or_default();
    let configured = crate::prefs::encoding_for(dir).unwrap_or(encoding_rs::UTF_8);
    let prior = encoding_rs::Encoding::for_bom(&before).map_or(configured, |(enc, _)| enc);
    let (original, _) = crate::prefs::decode_preview(&before, Some(prior));
    let (content, format) = prepare_save(&destination, content, format);
    let (text, bytes) = save_bytes(&content, &before, configured, format)?;
    let describe_encoding = |bytes: &[u8], encoding: &'static encoding_rs::Encoding| {
        if let Some((encoding, _)) = encoding_rs::Encoding::for_bom(bytes) {
            if encoding == encoding_rs::UTF_8 { tr!("core-system-utf-8-with-bom") } else { encoding.name() }
        } else {
            encoding.name()
        }
    };
    Ok(FormatPreview {
        configured_encoding: configured.name(),
        original_encoding: describe_encoding(&before, prior),
        output_encoding: describe_encoding(&bytes, prior),
        original_lines: describe_line_endings(&original),
        output_lines: describe_line_endings(&text),
        original_bytes: before.len(),
        output_bytes: bytes.len(),
        output_token: format_review_token(&destination, &bytes),
    })
}

fn describe_line_endings(text: &str) -> String {
    let mut crlf = 0;
    let mut lf = 0;
    let mut cr = 0;
    let mut bytes = text.bytes().peekable();
    while let Some(byte) = bytes.next() {
        match byte {
            b'\r' if bytes.next_if_eq(&b'\n').is_some() => crlf += 1,
            b'\r' => cr += 1,
            b'\n' => lf += 1,
            _ => {}
        }
    }
    let labels: Vec<_> = [("CRLF", crlf), ("LF", lf), ("CR", cr)].into_iter()
        .filter(|(_, count)| *count != 0).map(|(label, count)| format!("{count} {label}")).collect();
    if labels.is_empty() { tr!("core-system-no-line-endings").into() } else { labels.join(" · ") }
}

fn validate_format(dir: &Path, file: &str, format: SaveFormat) -> Result<(), String> {
    if !format.utf8_bom {
        return Ok(());
    }
    let attributes = run(dir, &["check-attr", "-z", "working-tree-encoding", "--", file]);
    if !attributes.ok {
        return Err(tr!("core-system-git-could-not-verify-the-file").into());
    }
    let encoding = attributes.stdout.split('\0').nth(2).unwrap_or_default();
    if matches!(encoding, "unspecified" | "unset") {
        Ok(())
    } else {
        Err(tr!("core-system-git-specifies-a-working-tree-encoding").into())
    }
}

fn check_content_token(bytes: Option<&[u8]>, expected: Option<&str>) -> Result<(), String> {
    if expected.is_some_and(|expected| content_token(bytes) != expected) {
        return Err(tr!("core-system-the-file-changed-outside-this-editor").into());
    }
    Ok(())
}

pub fn format_destination(dir: &Path, file: &str) -> Result<(std::path::PathBuf, String), String> {
    let root = dir.canonicalize().map_err(|error| error.to_string())?;
    let path = repo_file(&root, file)?;
    let destination = match std::fs::symlink_metadata(&path) {
        Ok(_) => path.canonicalize(),
        Err(error) if error.kind() == std::io::ErrorKind::NotFound => {
            let parent = path.parent().ok_or(tr!("core-system-file-has-no-parent-directory"))?;
            let name = path.file_name().ok_or(tr!("core-system-file-has-no-name"))?;
            parent.canonicalize().map(|parent| parent.join(name))
        }
        Err(error) => Err(error),
    }.map_err(|error| error.to_string())?;
    if !destination.starts_with(&root) || destination == root {
        return Err(tr!("core-system-the-file-resolves-outside-this-repository").into());
    }
    // A tracked symlink can also point into Git's own metadata (config, hooks). Never write there.
    let git_dir = git::run(&root, &["rev-parse", "--absolute-git-dir"]);
    let metadata = if git_dir.ok { Path::new(git_dir.stdout.trim()).canonicalize().ok() } else { None };
    let inside_metadata = metadata.as_ref().is_some_and(|metadata| destination.starts_with(metadata))
        || destination.strip_prefix(&root).is_ok_and(|relative| relative.components().any(|part| part.as_os_str().eq_ignore_ascii_case(".git")));
    if inside_metadata {
        return Err(tr!("core-system-the-file-resolves-into-the-repositorys").into());
    }
    let destination_file = destination.strip_prefix(&root).map_err(|error| error.to_string())?.to_str()
        .ok_or(tr!("core-system-the-resolved-path-is-not-valid"))?;
    let destination_file = if cfg!(windows) { destination_file.replace('\\', "/") } else { destination_file.to_owned() };
    Ok((destination, destination_file))
}

fn validate_format_paths(dir: &Path, file: &str, destination_file: &str, format: SaveFormat) -> Result<(), String> {
    validate_format(dir, file, format)?;
    if destination_file != file {
        validate_format(dir, destination_file, format)?;
    }
    Ok(())
}

fn format_review_token(destination: &Path, bytes: &[u8]) -> String {
    let mut hash = Sha256::new();
    let path = destination.as_os_str().as_encoded_bytes();
    hash.update((path.len() as u64).to_le_bytes());
    hash.update(path);
    hash.update(bytes);
    hash.finalize().iter().map(|byte| format!("{byte:02x}")).collect::<String>()
}

pub fn save_formatted_token(dir: &Path, file: &str, content: &str, expected: Option<&str>, format: SaveFormat, reviewed: Option<&str>) -> Result<String, String> {
    let (destination, destination_file) = format_destination(dir, file)?;
    let checked_file = if crate::manage::lfs_lockable(dir, &destination_file)? { Some(destination_file.as_str()) }
        else if destination_file != file && crate::manage::lfs_lockable(dir, file)? { Some(file) } else { None };
    if let Some(file) = checked_file {
        let locks = crate::manage::lfs_locks(dir).map_err(|error| tr!("core-system-could-not-verify-the-git-lfs", file = file, error = error))?;
        if !locks.iter().any(|lock| lock.ours && lock.path == file) {
            return Err(tr!("core-system-lock-with-git-lfs-before-editing", file = file));
        }
    }
    validate_format_paths(dir, file, &destination_file, format)?;
    let before = match std::fs::read(&destination) {
        Ok(bytes) => Some(bytes),
        Err(error) if error.kind() == std::io::ErrorKind::NotFound => None,
        Err(error) => return Err(error.to_string()),
    };
    check_content_token(before.as_deref(), expected)?;
    let configured = crate::prefs::encoding_for(dir).unwrap_or(encoding_rs::UTF_8);
    let (content, format) = prepare_save(&destination, content, format);
    let (_, bytes) = save_bytes(&content, before.as_deref().unwrap_or_default(), configured, format)?;
    let output = content_token(Some(&bytes));
    if reviewed.is_some_and(|reviewed| reviewed != format_review_token(&destination, &bytes)) {
        return Err(tr!("core-system-the-output-format-or-destination-changed").into());
    }
    let requested = repo_file(dir, file)?;
    publish_editor_file(&requested, &destination, before.as_deref(), |pending| std::io::Write::write_all(pending, &bytes))
        .map_err(|error| error.to_string())?;
    Ok(output)
}

fn save_bytes(content: &str, before: &[u8], configured: &'static encoding_rs::Encoding, format: SaveFormat) -> Result<(String, Vec<u8>), String> {
    let enc = encoding_rs::Encoding::for_bom(before).map_or(configured, |(encoding, _)| encoding);
    let (old_text, decoding_loss) = crate::prefs::decode_preview(before, Some(enc));
    if decoding_loss && !format.utf8_bom {
        return Err(format!("ENCODING_DECODE_LOSS: {}", tr!("core-system-existing-bytes-cannot-be-decoded")));
    }
    let text = match format.line_ending {
        Some(LineEnding::Lf) => content.replace("\r\n", "\n").replace('\r', "\n"),
        Some(LineEnding::Crlf) => content.replace("\r\n", "\n").replace('\r', "\n").replace('\n', "\r\n"),
        // A mixed file already carries per-line endings in the editor buffer.
        None if old_text.contains("\r\n") && old_text.split_inclusive('\n').all(|line| !line.ends_with('\n') || line.ends_with("\r\n")) => content.replace("\r\n", "\n").replace('\n', "\r\n"),
        None => content.to_owned(),
    };
    let bytes = if format.utf8_bom || before.starts_with(&[0xEF, 0xBB, 0xBF]) {
        [vec![0xEF, 0xBB, 0xBF], text.as_bytes().to_vec()].concat()
    } else {
        crate::prefs::encode(&text, enc, before.starts_with(&[0xFF, 0xFE]) || before.starts_with(&[0xFE, 0xFF]))?
    };
    Ok((text, bytes))
}

/// Follow an existing symlink while keeping the link itself intact. A same-directory
/// rename publishes only a complete file; a failed write/replace leaves the old file.
#[cfg(test)]
fn replace_file(path: &Path, bytes: &[u8]) -> std::io::Result<()> {
    use std::io::Write;
    replace_file_with(path, |file| file.write_all(bytes))
}
#[cfg(test)]
fn replace_file_with(path: &Path, write: impl FnOnce(&mut std::fs::File) -> std::io::Result<()>) -> std::io::Result<()> {
    let destination = match std::fs::symlink_metadata(path) { Ok(_) => std::fs::canonicalize(path)?, Err(error) if error.kind() == std::io::ErrorKind::NotFound => path.to_path_buf(), Err(error) => return Err(error) };
    replace_file_at(&destination, write)
}

/// Write `bytes` to `path` through a new temporary file beside it (created exclusively, under a
/// random name), so an existing file is replaced only once the new one is completely written.
pub fn write_replacing(path: &Path, bytes: &[u8]) -> std::io::Result<()> {
    replace_file_at(path, |file| std::io::Write::write_all(file, bytes))
}

pub(crate) fn replace_file_at(destination: &Path, write: impl FnOnce(&mut std::fs::File) -> std::io::Result<()>) -> std::io::Result<()> {
    publish_file(destination, write, || Ok(()), false)
}

// Formatting and flushing a large draft can take long enough for a second
// editor to save. Recheck the destination after sync and just before rename.
fn publish_editor_file(requested: &Path, destination: &Path, before: Option<&[u8]>, write: impl FnOnce(&mut std::fs::File) -> std::io::Result<()>) -> std::io::Result<()> {
    use std::io::Read;
    let verify = || {
        let changed = || std::io::Error::other(tr!("core-system-the-file-changed-outside-this-editor"));
        let Some(before) = before else {
            let parent = requested.parent().ok_or_else(changed)?.canonicalize()?;
            if destination.parent() != Some(parent.as_path()) || requested.symlink_metadata().is_ok() {
                return Err(changed());
            }
            return Ok(());
        };
        if requested.canonicalize().ok().as_deref() != Some(destination) { return Err(changed()); }
        let mut disk = std::fs::File::open(destination)?;
        if disk.metadata()?.len() != before.len() as u64 { return Err(changed()); }
        let mut buf = [0; 32768];
        for chunk in before.chunks(buf.len()) {
            disk.read_exact(&mut buf[..chunk.len()])?;
            if chunk != &buf[..chunk.len()] { return Err(changed()); }
        }
        if disk.read(&mut buf[..1])? != 0 { return Err(changed()); }
        Ok(())
    };
    publish_file(destination, write, verify, before.is_none())
}

fn publish_file(destination: &Path, write: impl FnOnce(&mut std::fs::File) -> std::io::Result<()>,
                verify: impl FnOnce() -> std::io::Result<()>, create_only: bool) -> std::io::Result<()> {
    let parent = destination.parent().ok_or_else(|| std::io::Error::other(tr!("core-system-file-has-no-parent-directory")))?;
    let mut pending = tempfile::NamedTempFile::new_in(parent)?;
    write(pending.as_file_mut())?;
    if let Ok(metadata) = std::fs::metadata(destination) {
        pending.as_file().set_permissions(metadata.permissions())?;
    }
    pending.as_file().sync_all()?;
    let pending = pending.into_temp_path();
    verify()?;
    if create_only {
        pending.persist_noclobber(destination).map_err(|e| e.error)?;
        return Ok(());
    }
    #[cfg(windows)]
    if destination.exists() {
        use std::os::windows::ffi::OsStrExt;
        let target: Vec<u16> = destination.as_os_str().encode_wide().chain(Some(0)).collect();
        let source: Vec<u16> = pending.as_os_str().encode_wide().chain(Some(0)).collect();
        // ReplaceFile preserves the destination ACL and attributes on Windows.
        // SAFETY: both buffers are NUL-terminated UTF-16 paths that outlive the call; the optional
        // backup name, exclusion and reserved pointers are null as the API permits.
        let replaced = unsafe { windows_sys::Win32::Storage::FileSystem::ReplaceFileW(target.as_ptr(), source.as_ptr(), std::ptr::null(), 0, std::ptr::null(), std::ptr::null()) };
        if replaced == 0 { return Err(std::io::Error::last_os_error()); }
        return Ok(());
    }
    pending.persist(destination).map_err(|e| e.error)?;
    Ok(())
}

#[derive(Serialize)]
pub struct HistoryEntry {
    #[serde(flatten)]
    pub commit: Commit,
    /// The file's path in that commit (it may have been renamed since).
    pub path: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub original_path: Option<String>,
    pub status: char,
}

#[derive(Clone, Deserialize, Serialize)]
pub struct FileHistoryCursor {
    pub tip: String,
    pub offset: usize,
}

#[derive(Serialize)]
pub struct FileHistoryPage {
    pub entries: Vec<HistoryEntry>,
    pub cursor: Option<FileHistoryCursor>,
}

pub fn file_history_page(dir: &Path, file: &str, cursor: Option<FileHistoryCursor>, page_size: usize) -> Result<FileHistoryPage, String> {
    let mut cursor = match cursor {
        Some(cursor) if matches!(cursor.tip.len(), 40 | 64) && cursor.tip.bytes().all(|byte| byte.is_ascii_hexdigit()) => cursor,
        Some(_) => return Err(tr!("core-system-reload-the-file-history-to-continue").into()),
        None => {
            let head = git::run(dir, &["rev-parse", "--verify", "HEAD"]);
            if !head.ok { return Err(head.message()); }
            FileHistoryCursor { tip: head.stdout.trim().to_owned(), offset: 0 }
        }
    };
    // Git can lose the path of an older rename when --skip passes the rename itself.
    // Walk the fixed starting commit with --follow and advance the offset after parsing.
    let max = cursor.offset.checked_add(page_size + 1).ok_or(tr!("core-system-this-history-position-is-invalid"))?;
    let page = read_file_history(dir, file, &cursor.tip, max)?;
    let more = page.len() > cursor.offset + page_size;
    let entries: Vec<_> = page.into_iter().skip(cursor.offset).take(page_size).collect();
    cursor.offset = cursor.offset.saturating_add(entries.len());
    Ok(FileHistoryPage { entries, cursor: more.then_some(cursor) })
}

#[cfg(test)]
pub fn history(dir: &Path, file: &str, max: usize) -> Result<Vec<HistoryEntry>, String> {
    read_file_history(dir, file, "HEAD", max)
}

fn read_file_history(dir: &Path, file: &str, tip: &str, max: usize) -> Result<Vec<HistoryEntry>, String> {
    let count = format!("-n{max}");
    let output = run(dir, &["--literal-pathspecs", "log", "--encoding=UTF-8", "--root", "--follow", "-M", &count, "--name-status", "-z",
        "--format=%H%x00%P%x00%aN%x00%aE%x00%at%x00%s%x00%b%x00", tip, "--", file]);
    if !output.ok { return Err(output.message()); }
    let fields: Vec<_> = output.stdout.split('\0').collect();
    let mut position = 0; let mut entries = Vec::new();
    while position < fields.len() {
        while position < fields.len() && fields[position].trim_matches(['\r', '\n']).is_empty() { position += 1; }
        if position + 7 > fields.len() { break; }
        let Some(commit) = git::parse_commit_fields(&fields[position..position + 7]) else { break; };
        position += 7;
        let mut path = file.to_owned(); let mut original_path = None; let mut status = 'M'; let mut found = false;
        while position < fields.len() {
            let token = fields[position].trim_start_matches(['\r', '\n']);
            if token.is_empty() { position += 1; continue; }
            let kind = token.chars().next().unwrap();
            if !matches!(kind, 'A' | 'M' | 'D' | 'R' | 'C' | 'T' | 'U' | 'X' | 'B') || !token[1..].bytes().all(|byte| byte.is_ascii_digit()) { break; }
            position += 1;
            let names = if matches!(kind, 'R' | 'C') { 2 } else { 1 };
            if position + names > fields.len() { break; }
            if !found {
                path = fields[position + names - 1].into();
                original_path = (names == 2).then(|| fields[position].to_owned());
                status = kind;
                found = true;
            }
            position += names;
        }
        entries.push(HistoryEntry { commit, path, original_path, status });
    }
    Ok(entries)
}

#[derive(Serialize, Clone, Debug)]
pub struct BlameRevision {
    pub sha: String,
    pub path: String,
}

#[derive(Serialize, Clone, Debug)]
pub struct BlameLine {
    pub sha: String,
    pub author: String,
    pub time: i64,
    pub summary: String,
    pub line: usize,
    pub text: String,
    /// Exact source terminator, kept out of the rendered row.
    #[serde(skip)]
    pub terminator: &'static str,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub previous: Option<BlameRevision>,
}

pub fn blame_text(lines: &[BlameLine]) -> String {
    let mut text = String::new();
    for line in lines {
        text.push_str(&line.text);
        text.push_str(line.terminator);
    }
    text
}

// Git splits bytes at 0x0a. In UTF-16 that byte can occur within a
// non-newline code unit, or leave a dangling NUL at the end of the file.
// Map the start of each decoded line to its original porcelain row.
fn blame_source_rows(bytes: &[u8], encoding: &'static encoding_rs::Encoding) -> Vec<usize> {
    let little = encoding == encoding_rs::UTF_16LE;
    if !little && encoding != encoding_rs::UTF_16BE { return Vec::new(); }
    let mut rows = vec![1];
    let mut row = 1;
    for pair in bytes.as_chunks::<2>().0 {
        row += pair.iter().filter(|&&b| b == b'\n').count();
        if pair == if little { b"\n\0" } else { b"\0\n" } { rows.push(row); }
    }
    rows
}

fn blame_path(raw: &str) -> Option<String> {
    let Some(quoted) = raw.strip_prefix('"') else { return Some(raw.to_owned()) };
    let mut input = quoted.strip_suffix('"')?.bytes();
    let mut path = Vec::with_capacity(raw.len());
    while let Some(byte) = input.next() {
        if byte != b'\\' {
            path.push(byte);
            continue;
        }
        path.push(match input.next()? {
            b'\\' => b'\\',
            b'"' => b'"',
            b'a' => 7,
            b'b' => 8,
            b't' => b'\t',
            b'n' => b'\n',
            b'v' => 11,
            b'f' => 12,
            b'r' => b'\r',
            b @ b'0'..=b'3' => {
                let second = input.next()?.checked_sub(b'0').filter(|value| *value < 8)?;
                let third = input.next()?.checked_sub(b'0').filter(|value| *value < 8)?;
                (b - b'0') * 64 + second * 8 + third
            }
            _ => return None,
        });
    }
    String::from_utf8(path).ok()
}

/// Who last changed each line (`git blame --porcelain`). `rev` None = working folder.
pub fn blame(dir: &Path, file: &str, rev: Option<&str>, ignore_revs: bool) -> Result<Vec<BlameLine>, String> {
    // `git blame` does not accept --end-of-options, so a revision must never look like an option.
    if rev.is_some_and(|rev| rev.is_empty() || rev.starts_with('-')) { return Err(tr!("core-system-choose-a-commit-to-blame").into()); }
    let bytes = preview_contents(dir, rev.unwrap_or(WORKDIR), file, PREVIEW_MAX)
        .checked(tr!("core-system-could-not-read-this-file-for"), tr!("core-system-this-file-exceeds-the-2-mb"))?;
    let line_count = bytes.iter().filter(|&&b| b == b'\n').count() + usize::from(!bytes.is_empty() && !bytes.ends_with(b"\n"));
    if line_count > 100_000 { return Err(tr!("core-system-this-file-exceeds-the-100-000").into()); }
    // Use the same decoded bytes as the file preview. Porcelain supplies
    // ownership metadata only and always adds a line terminator.
    let configured = crate::prefs::encoding_for(dir).unwrap_or(encoding_rs::UTF_8);
    let (source, encoding, _) = configured.decode(&bytes);
    let source_rows = blame_source_rows(&bytes, encoding);
    let mut source_lines = source.split_inclusive('\n');
    let repository_list = ignore_revs && std::fs::symlink_metadata(dir.join(".git-blame-ignore-revs")).is_ok_and(|file| file.is_file());
    let run_blame = |ignore: Option<&str>| {
        let mut args = vec!["--literal-pathspecs", "-c", "core.quotePath=false", "blame", "--porcelain", "--no-textconv"];
        if let Some(list) = ignore { args.extend(["--ignore-revs-file", list]); }
        if let Some(r) = rev { args.push(r); }
        args.extend(["--", file]);
        git::run_limited(dir, &args, 16 * 1024 * 1024)
    };
    let mut o = run_blame(if repository_list { Some(".git-blame-ignore-revs") } else if ignore_revs { None } else { Some("") });
    if !o.ok && ignore_revs {
        // A malformed or abbreviated entry in an ignore-revs list makes Git refuse the whole blame.
        // Fall back to an ordinary blame so one bad line in the repository cannot disable the view.
        let plain = run_blame(Some(""));
        if plain.ok { o = plain; }
    }
    if !o.ok {
        return Err(o.message());
    }
    #[derive(Clone, Default)]
    struct BlameMetadata {
        author: String,
        time: i64,
        summary: String,
        previous: Option<BlameRevision>,
    }
    let valid_sha = |sha: &str| matches!(sha.len(), 40 | 64) && sha.bytes().all(|b| b.is_ascii_hexdigit());
    let mut info: std::collections::HashMap<String, BlameMetadata> = Default::default();
    let mut out = Vec::new();
    let mut cur_sha = String::new();
    let mut cur_line = 0usize;
    let mut current = BlameMetadata::default();
    let mut group_start = false;
    let mut has_filename = false;
    for l in o.stdout.lines() {
        if l.starts_with('\t') {
            if group_start {
                // Porcelain omits repeated commit metadata. A fresh filename marks
                // a distinct origin, whose previous revision must come from its own group.
                if !has_filename && current.previous.is_none() {
                    current.previous = info.get(&cur_sha).and_then(|metadata| metadata.previous.clone());
                }
                info.entry(cur_sha.clone()).or_insert_with(|| current.clone());
                group_start = false;
            }
            let line = out.len() + 1;
            if cur_line != source_rows.get(line - 1).copied().unwrap_or(line) { continue; }
            let Some(raw) = source_lines.next() else { continue };
            let (text, terminator) = if let Some(text) = raw.strip_suffix("\r\n") {
                (text, "\r\n")
            } else if let Some(text) = raw.strip_suffix('\n') {
                (text, "\n")
            } else { (raw, "") };
            out.push(BlameLine {
                sha: cur_sha.clone(), author: current.author.clone(), time: current.time,
                summary: current.summary.clone(), line, text: text.to_owned(), terminator, previous: current.previous.clone(),
            });
        } else if let Some(v) = l.strip_prefix("author ") {
            current.author = v.to_owned();
        } else if let Some(v) = l.strip_prefix("author-time ") {
            current.time = v.parse().unwrap_or(0);
        } else if let Some(v) = l.strip_prefix("summary ") {
            current.summary = v.to_owned();
        } else if l.starts_with("filename ") {
            has_filename = true;
        } else if let Some((sha, path)) = l.strip_prefix("previous ").and_then(|value| value.split_once(' ')).filter(|(sha, _)| valid_sha(sha)) {
            current.previous = blame_path(path).map(|path| BlameRevision { sha: sha.to_owned(), path });
        } else {
            let mut it = l.split_whitespace();
            if let (Some(sha), Some(_orig), Some(fin)) = (it.next(), it.next(), it.next()) {
                if valid_sha(sha) {
                    cur_sha = sha.to_string();
                    cur_line = fin.parse().unwrap_or(0);
                    if it.next().is_some() {
                        current = info.get(sha).cloned().unwrap_or_default();
                        current.previous = None;
                        has_filename = false;
                        group_start = true;
                    }
                }
            }
        }
    }
    if source_lines.next().is_some() {
        return Err(tr!("core-system-the-file-changed-outside-this-editor").into());
    }
    Ok(out)
}

#[derive(Serialize)]
pub struct Stats {
    pub sha: String,
    pub files: u32,
    pub added: u32,
    pub deleted: u32,
}

/// Files changed, lines added and removed for each commit (the graph's CHANGES column).
pub fn stats(dir: &Path, shas: &[String]) -> Result<Vec<Stats>, String> {
    if shas.is_empty() {
        return Ok(Vec::new());
    }
    let mut args: Vec<&str> = vec!["log", "--encoding=UTF-8", "--root", "--no-walk=unsorted", "--diff-merges=first-parent", "--shortstat", "--format=%x1e%H"];
    args.extend(shas.iter().map(|s| s.as_str()));
    let o = run(dir, &args);
    if !o.ok { return Err(o.message()); }
    let mut out = Vec::new();
    for rec in o.stdout.split('\x1e').filter(|r| !r.trim().is_empty()) {
        let mut lines = rec.lines().filter(|l| !l.trim().is_empty());
        let sha = lines.next().unwrap_or("").trim().to_string();
        let mut s = Stats { sha, files: 0, added: 0, deleted: 0 };
        if let Some(stat) = lines.next() {
            for part in stat.split(',') {
                let n: u32 = part.split_whitespace().next().and_then(|x| x.parse().ok()).unwrap_or(0);
                if part.contains("file") {
                    s.files = n;
                } else if part.contains("insertion") {
                    s.added = n;
                } else if part.contains("deletion") {
                    s.deleted = n;
                }
            }
        }
        out.push(s);
    }
    Ok(out)
}

/// Files that differ between two points (`to` may be WORKDIR).
pub fn range_files(dir: &Path, from: &str, to: &str) -> Result<Vec<FileChange>, String> {
    let mut args = vec!["diff", "--name-status", "-z", "-M", from];
    if to != WORKDIR {
        args.push(to);
    }
    let o = run(dir, &args);
    if !o.ok { return Err(o.message()); }
    let mut out = Vec::new();
    let mut it = o.stdout.split('\0').filter(|s| !s.is_empty());
    while let Some(st) = it.next() {
        let ch = st.chars().next().unwrap_or('M');
        if ch == 'R' || ch == 'C' {
            let original_path = it.next().map(str::to_owned);
            if let Some(p) = it.next() {
                out.push(FileChange { path: p.to_string(), original_path, status: 'R' });
            }
        } else if let Some(p) = it.next() {
            out.push(FileChange { path: p.to_string(), original_path: None, status: ch });
        }
    }
    Ok(out)
}

/// Every tracked file (for the file history finder).
pub fn tracked_files(dir: &Path) -> Result<Vec<String>, String> {
    let output = run(dir, &["ls-files", "--deduplicate", "-z"]);
    if !output.ok { return Err(output.message()); }
    Ok(output.stdout.split('\0').filter(|s| !s.is_empty()).map(str::to_owned).collect())
}

#[cfg(test)]
mod tests {
    use super::*;

    const DIFF: &str = "diff --git a/f b/f\n--- a/f\n+++ b/f\n@@ -1,3 +1,4 @@\n a\n-b\n+B\n+new\n c\n@@ -9,1 +10,1 @@\n-x\n+y\n";

    #[test]
    fn image_diff_requires_a_real_extension() {
        for name in ["png", "jpg", "gif", "nested/.png", "folder.png/file"] {
            assert_eq!(mime_of(name), None, "{name}");
        }
        assert_eq!(mime_of("icons/logo.PNG"), Some("image/png"));
    }

    #[test]
    fn image_diff_keeps_svg_source_as_text() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        assert!(run(dir, &["init", "-q"]).ok);
        let file = "icon.SVG";
        std::fs::write(dir.join(file), "<svg width=\"1\"/>").unwrap();
        assert!(run(dir, &["add", "--force", "--", file]).ok);
        std::fs::write(dir.join(file), "<svg width=\"2\"/>").unwrap();
        let v = versions(dir, &DiffSource::Unstaged, file, None, false);
        assert!(!v.binary);
        assert_eq!(v.image_kind, Some(ImageKind::Vector));
        assert_eq!(v.old.as_deref(), Some("<svg width=\"1\"/>"));
        assert_eq!(v.new.as_deref(), Some("<svg width=\"2\"/>"));
        for (url, source) in [(v.old_image.as_deref(), "<svg width=\"1\"/>"), (v.new_image.as_deref(), "<svg width=\"2\"/>")] {
            let (_, payload) = url.expect("svg sides carry image data").split_once(";base64,").expect("data url");
            assert_eq!(base64::engine::general_purpose::STANDARD.decode(payload).unwrap(), source.as_bytes());
        }
    }

    #[test]
    fn image_diff_sends_raster_files_as_raster_images() {
        // A valid 1 × 1 RGBA PNG.
        let png: &[u8] = &[
            0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52,
            0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4,
            0x89, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0xF8, 0xCF, 0xC0, 0xF0,
            0x1F, 0x00, 0x05, 0x00, 0x01, 0xFF, 0x89, 0x99, 0x3D, 0x1D, 0x00, 0x00, 0x00, 0x00, 0x49, 0x45,
            0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
        ];
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        assert!(run(dir, &["init", "-q"]).ok);
        let file = "pixel.png";
        std::fs::write(dir.join(file), png).unwrap();
        assert!(run(dir, &["add", "--force", "--", file]).ok);
        std::fs::write(dir.join(file), b"not a png at all").unwrap();
        let v = versions(dir, &DiffSource::Unstaged, file, None, false);
        assert_eq!(v.image_kind, Some(ImageKind::Raster));
        assert!(v.binary);
        assert!(v.old.is_none() && v.new.is_none());
        assert!(v.old_image.as_deref().is_some_and(|url| url.starts_with("data:image/png;base64,")));
        assert!(v.new_image.as_deref().is_some_and(|url| url.starts_with("data:image/png;base64,")));
    }

    #[test]
    fn image_diff_checks_svg_encoding_on_each_side() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        assert!(run(dir, &["init", "-q"]).ok);
        let file = "icon.svg";
        let write = |bytes: &[u8]| std::fs::write(dir.join(file), bytes).unwrap();
        let preview = || versions(dir, &DiffSource::Unstaged, file, None, false);
        write(&crate::prefs::encode("<svg/>", encoding_rs::UTF_16BE, true).unwrap());
        assert!(run(dir, &["add", "--force", "--", file]).ok);
        for encoding in [encoding_rs::UTF_16LE, encoding_rs::UTF_8] {
            write(&crate::prefs::encode("<svg></svg>", encoding, true).unwrap());
            let v = preview();
            assert!(!v.binary && v.decoded_comparison);
            assert_eq!(v.old.as_deref(), Some("<svg/>"));
            assert_eq!(v.new.as_deref(), Some("<svg></svg>"));
        }
        for bytes in [b"\xff\xfe\0\0".as_slice(), b"\xff\xfe<", b"a\0b"] {
            write(bytes);
            assert!(preview().binary);
        }
    }

    #[test]
    fn binary_test_matches_libgit2() {
        assert!(!is_binary(b"hello
world
	ok"));
        assert!(is_binary(b"abc\0def"));
        assert!(is_binary(&[0xFF, 0xFE, b'a', 0]));
        assert!(!is_binary(&[0xEF, 0xBB, 0xBF, b'a', b'b']));
        // 128 printable characters allow one control character (128 >> 7 = 1, and 1 < 1 is false)...
        let mut t = vec![b'a'; 128];
        t.push(1);
        assert!(!is_binary(&t));
        // ...but not two.
        t.push(2);
        assert!(is_binary(&t));
        // ESC, BS and FF count as printable; TAB, LF, VT and CR are neutral.
        assert!(!is_binary(&[27, 8, 12]));
        assert!(!is_binary(&[9, 10, 11, 13]));
        assert!(is_binary(&[14]));
        // Only the first 8000 bytes are looked at.
        let mut big = vec![b'a'; 8000];
        big.push(0);
        assert!(!is_binary(&big));
    }

    #[test]
    fn preserve_mixed_endings_on_save() {
        let text = "one\r\ntwo\nthree!\n";
        let (_, bytes) = save_bytes(text, b"one\r\ntwo\nthree\n", encoding_rs::UTF_8, SaveFormat::default()).unwrap();
        assert_eq!(bytes, text.as_bytes());
    }

    #[test]
    fn hunks_apply_only_at_their_own_line() {
        let patch = "--- a/f\n+++ b/f\n@@ -2,2 +2,2 @@\n b\n-c\n+C\n";
        // Forward: lines 2-3 must be "b", "c".
        assert!(check_hunks_exact("a\nb\nc\nd\n", patch, false).is_ok());
        // The same text one line lower would be found by git apply, but not by libgit2.
        assert_eq!(check_hunks_exact("x\na\nb\nc\nd\n", patch, false).unwrap_err(), "hunk at line 2 did not apply");
        // Reverse (revert): match the new side, including its actual line endings.
        assert!(check_hunks_exact("a\nb\nC\nd\n", patch, true).is_ok());
        assert!(check_hunks_exact("a\r\nb\r\nC\r\nd\r\n", patch, true).is_err());
        let crlf_patch = "--- a/f\n+++ b/f\n@@ -2,2 +2,2 @@\n b\r\n-c\r\n+C\r\n";
        assert!(check_hunks_exact("a\r\nb\r\nC\r\nd\r\n", crlf_patch, true).is_ok());
    }

    #[test]
    fn exact_hunks_follow_insertions_and_deletions() {
        let inserted = "--- a/f\n+++ b/f\n@@ -1,1 +1,2 @@\n a\n+inserted\n@@ -3,1 +4,1 @@\n-c\n+C\n";
        assert!(check_hunks_exact("a\nb\nc\n", inserted, false).is_ok());
        assert!(check_hunks_exact("a\ninserted\nb\nC\n", inserted, true).is_ok());
        let deleted = "--- a/f\n+++ b/f\n@@ -1,2 +1,1 @@\n a\n-b\n@@ -4,1 +3,1 @@\n-d\n+D\n";
        assert!(check_hunks_exact("a\nb\nc\nd\n", deleted, false).is_ok());
        assert!(check_hunks_exact("a\nc\nD\n", deleted, true).is_ok());
        let insert_after_first = "--- a/f\n+++ b/f\n@@ -1,0 +2,1 @@\n+inserted\n@@ -2,1 +3,1 @@\n-b\n+B\n";
        assert!(check_hunks_exact("a\nb\n", insert_after_first, false).is_ok());
    }

    #[test]
    fn exact_hunks_preserve_final_newline_and_patch_bytes() {
        let patch = "--- a/f\n+++ b/f\n@@ -1 +1 @@\n-old\n\\ No newline at end of file\n+new\n";
        assert!(check_hunks_exact("old", patch, false).is_ok());
        assert!(check_hunks_exact("old\n", patch, false).is_err());
        assert!(check_hunks_exact("new\n", patch, true).is_ok());
        assert!(check_hunks_exact("new", patch, true).is_err());
        let crlf = "--- a/f\n+++ b/f\n@@ -1 +1 @@\n-old\r\n+new\r\n";
        let partial = partial_patch(crlf, 0, None, false).unwrap();
        assert!(partial.contains("-old\r\n+new\r\n"));
        assert!(check_hunks_exact("old\r\n", &partial, false).is_ok());
        assert!(check_hunks_exact("", "--- a/f\n+++ b/f\n@@ -1 +1 @@\n-\n+x\n", false).is_err());
    }

    #[test]
    fn whole_hunk_patch() {
        let p = partial_patch(DIFF, 1, None, false).unwrap();
        assert!(p.starts_with("diff --git"));
        assert!(p.contains("@@ -9,1 +9,1 @@\n-x\n+y\n"));
        assert!(!p.contains("+new"));
    }

    #[test]
    fn line_patch_forward_and_reverse() {
        // body indexes: 0 " a", 1 "-b", 2 "+B", 3 "+new", 4 " c"; choose only "+new"
        let p = partial_patch(DIFF, 0, Some(&[3]), false).unwrap();
        assert!(p.contains(" a\n b\n+new\n c\n"), "{p}");
        let r = partial_patch(DIFF, 0, Some(&[3]), true).unwrap();
        // reverse: unchosen "+B" is already there (context), unchosen "-b" is gone (dropped)
        assert!(r.contains(" a\n B\n+new\n c\n"), "{r}");
        assert!(!r.contains("-b"));
    }
}

/// A file inside the repository's working folder. Refuses absolute paths and `..`, so the file actions below never
/// reach outside the repository.
pub fn repo_file(dir: &Path, file: &str) -> Result<std::path::PathBuf, String> {
    repo_path(dir, Path::new(file))
}

pub(crate) fn repo_path(dir: &Path, rel: &Path) -> Result<std::path::PathBuf, String> {
    if rel.as_os_str().is_empty() || rel.is_absolute() || rel.components().any(|c| !matches!(c, std::path::Component::Normal(_))) {
        return Err(tr!("core-system-is-not-a-file-in-this", file = rel.to_string_lossy()));
    }
    // Push component by component: `dir.join("src/main.rs")` keeps the forward slash, and the Windows shell
    // APIs behind "Open in File Manager" (SHParseDisplayName) reject mixed separators.
    let mut full = dir.to_path_buf();
    for c in rel.components() {
        full.push(c);
    }
    Ok(full)
}

/// Largest file "Copy file contents" puts on the clipboard.
pub const COPY_CONTENTS_MAX: usize = 10 * 1024 * 1024;

/// The text of a file, from the working folder or (with `rev`) as it was in a commit, for "Copy file contents".
/// Binary files are refused by the same rule as the diff view (is_binary).
pub fn file_text(dir: &Path, file: &str, rev: Option<&str>) -> Result<String, String> {
    repo_file(dir, file)?;
    let source = rev.filter(|rev| !rev.is_empty()).unwrap_or(WORKDIR);
    let bytes = preview_contents(dir, source, file, COPY_CONTENTS_MAX)
        .checked(tr!("core-system-could-not-read-this-file-it"), tr!("core-system-this-file-is-too-large-to"))?;
    let configured = crate::prefs::encoding_for(dir).unwrap_or(encoding_rs::UTF_8);
    let (text, encoding, loss) = configured.decode(&bytes);
    let utf16 = encoding == encoding_rs::UTF_16LE || encoding == encoding_rs::UTF_16BE;
    if (utf16 && (loss || is_binary(text.as_bytes()))) || (!utf16 && is_binary(&bytes)) {
        return Err(tr!("core-system-this-is-a-binary-file-so").into());
    }
    Ok(text.into_owned())
}

#[cfg(test)]
mod file_action_tests {
    use super::*;

    #[test]
    fn clipboard_contents_distinguish_index_worktree_and_saved_commit() {
        let dir = std::env::temp_dir().join(format!("gitcraft-copy-index-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        for args in [&["init", "-q"][..], &["config", "user.name", "Test"], &["config", "user.email", "t@example.com"], &["config", "commit.gpgsign", "false"]] {
            assert!(git::run(&dir, args).ok);
        }
        std::fs::write(dir.join("a.txt"), "saved\n").unwrap();
        assert!(git::run(&dir, &["add", "."]).ok);
        assert!(git::run(&dir, &["commit", "-qm", "saved"]).ok);
        std::fs::write(dir.join("a.txt"), "staged\n").unwrap();
        assert!(git::run(&dir, &["add", "."]).ok);
        std::fs::write(dir.join("a.txt"), "working\n").unwrap();
        assert_eq!(file_text(&dir, "a.txt", Some(":")).unwrap().replace("\r\n", "\n"), "staged\n");
        assert_eq!(file_text(&dir, "a.txt", None).unwrap().replace("\r\n", "\n"), "working\n");
        assert_eq!(file_text(&dir, "a.txt", Some("HEAD")).unwrap().replace("\r\n", "\n"), "saved\n");
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn repo_file_stays_inside_the_repository() {
        let dir = Path::new(if cfg!(windows) { "C:/repo" } else { "/repo" });
        assert!(repo_file(dir, "src/main.rs").is_ok());
        assert!(repo_file(dir, "../secret.txt").is_err());
        assert!(repo_file(dir, "src/../../x").is_err());
        assert!(repo_file(dir, "").is_err());
        if cfg!(windows) { assert!(repo_file(dir, "C:/Windows/win.ini").is_err()); }
        assert!(repo_file(dir, "/etc/passwd").is_err());
    }

    #[cfg(windows)]
    #[test]
    fn repo_file_uses_only_backslashes_on_windows() {
        let p = repo_file(Path::new(r"C:\repo"), "src/ui/main.rs").unwrap();
        assert_eq!(p.to_string_lossy(), r"C:\repo\src\ui\main.rs");
    }
}

#[cfg(test)]
mod preview_tests {
    use super::*;
    #[test]
    fn oversized_working_files_require_an_explicit_preview_and_keep_small_sides() {
        let dir = tempfile::tempdir().unwrap();
        let path = dir.path().join("large.txt");
        let file = std::fs::File::create(&path).unwrap();
        file.set_len(PREVIEW_MAX as u64 + 1).unwrap();
        let src = DiffSource::Unstaged;
        let preview = versions_with_limit(dir.path(), &src, "large.txt", None, true, false);
        assert!(preview.too_large);
        assert!(preview.new.is_none());
        assert!(!preview.editable);
        assert!(matches!(preview_contents(dir.path(), WORKDIR, "large.txt", LARGE_PREVIEW_MAX), PreviewBytes::Ready(_)));
        file.set_len(LARGE_PREVIEW_MAX as u64 + 1).unwrap();
        assert!(versions_with_limit(dir.path(), &src, "large.txt", None, true, true).too_large);
        std::fs::write(&path, "small file").unwrap();
        let small = versions_with_limit(dir.path(), &src, "large.txt", None, true, false);
        assert!(!small.too_large);
        assert_eq!(small.new.as_deref(), Some("small file"));
    }

    #[test]
    fn oversized_git_blobs_are_rejected_before_previewing() {
        let dir = tempfile::tempdir().unwrap();
        assert!(run(dir.path(), &["init"]).ok);
        std::fs::write(dir.path().join("large.txt"), vec![b'x'; PREVIEW_MAX + 1]).unwrap();
        assert!(run(dir.path(), &["add", "large.txt"]).ok);
        assert!(matches!(preview_contents(dir.path(), ":", "large.txt", PREVIEW_MAX), PreviewBytes::TooLarge(size) if size == PREVIEW_MAX as u64 + 1));
        assert_eq!(preview_contents(dir.path(), ":", "large.txt", LARGE_PREVIEW_MAX).size(), Some(PREVIEW_MAX as u64 + 1));
    }
}

#[cfg(test)]
mod resource_regressions {
    use super::*;
    #[test]
    fn collection_errors_are_not_empty_results() {
        let temp = tempfile::tempdir().unwrap();
        assert!(history(temp.path(), "file", 10).is_err());
        assert!(tracked_files(temp.path()).is_err());
        assert!(range_files(temp.path(), "HEAD", WORKDIR).is_err());
        assert!(run(temp.path(), &["init"]).ok);
        assert!(run(temp.path(), &["-c", "user.name=Test", "-c", "user.email=test@example.invalid", "-c", "commit.gpgsign=false", "commit", "--allow-empty", "-m", "root"]).ok);
        assert!(history(temp.path(), "absent", 10).unwrap().is_empty());
        assert!(history(temp.path(), "absent", 10).is_ok());
    }
    #[test]
    fn editor_publication_rejects_changes_while_writing_the_temporary_file() {
        use std::io::Write;
        let temp = tempfile::tempdir().unwrap();
        let path = temp.path().join("file.txt");
        for original in [Some(&b"original"[..]), None] {
            if let Some(bytes) = original { std::fs::write(&path, bytes).unwrap(); }
            let destination = temp.path().canonicalize().unwrap().join("file.txt");
            let result = publish_editor_file(&path, &destination, original, |pending| {
                pending.write_all(b"draft")?;
                std::fs::write(&path, b"external")
            });
            assert!(result.is_err());
            assert_eq!(std::fs::read(&path).unwrap(), b"external");
            std::fs::remove_file(&path).unwrap();
            assert_eq!(std::fs::read_dir(temp.path()).unwrap().count(), 0);
        }
    }

    #[test]
    fn failed_staged_write_and_replace_preserve_original() {
        use std::io::Write;
        let temp = tempfile::tempdir().unwrap(); let file = temp.path().join("file.txt");
        std::fs::write(&file, "original").unwrap();
        assert!(replace_file_with(&file, |pending| { pending.write_all(b"partial")?; Err(std::io::Error::other("injected disk full")) }).is_err());
        assert_eq!(std::fs::read(&file).unwrap(), b"original");
        // Replacing a directory fails at publication after the temporary file is complete.
        let directory = temp.path().join("directory"); std::fs::create_dir(&directory).unwrap();
        std::fs::write(directory.join("original"), "kept").unwrap();
        assert!(replace_file(&directory, b"replacement").is_err());
        assert_eq!(std::fs::read_to_string(directory.join("original")).unwrap(), "kept");
        replace_file(&file, b"complete").unwrap(); assert_eq!(std::fs::read(&file).unwrap(), b"complete");
        assert_eq!(std::fs::read_dir(temp.path()).unwrap().count(), 2);
    }
    #[cfg(unix)]
    #[test]
    fn replacement_preserves_symlink_and_executable_permissions() {
        use std::os::unix::fs::{symlink, PermissionsExt};
        let temp = tempfile::tempdir().unwrap(); let target = temp.path().join("target"); let link = temp.path().join("link");
        std::fs::write(&target, "old").unwrap(); std::fs::set_permissions(&target, std::fs::Permissions::from_mode(0o751)).unwrap(); symlink(&target, &link).unwrap();
        replace_file(&link, b"new").unwrap(); assert!(link.is_symlink()); assert_eq!(std::fs::read(&target).unwrap(), b"new");
        assert_eq!(std::fs::metadata(target).unwrap().permissions().mode() & 0o777, 0o751);
    }
    #[cfg(unix)]
    #[test]
    fn editor_save_rejects_an_external_target_and_parent() {
        use std::os::unix::fs::symlink;
        let repository = tempfile::tempdir().unwrap();
        let external = tempfile::tempdir().unwrap();
        let destination = external.path().join("notes.txt");
        std::fs::write(&destination, "untouched").unwrap();
        symlink(&destination, repository.path().join("notes.txt")).unwrap();
        symlink(external.path(), repository.path().join("linked-dir")).unwrap();
        for file in ["notes.txt", "linked-dir/missing.txt"] {
            assert!(save_checked_mode(repository.path(), file, "edited", None, false).unwrap_err().contains("outside this repository"));
        }
        assert_eq!(std::fs::read_to_string(destination).unwrap(), "untouched");
        assert!(!external.path().join("missing.txt").exists());
        assert!(std::process::Command::new("git").args(["init", "-q"]).current_dir(repository.path()).status().unwrap().success());
        let config = repository.path().join(".git/config");
        let original = std::fs::read(&config).unwrap();
        symlink(&config, repository.path().join("settings-link")).unwrap();
        assert!(save_checked_mode(repository.path(), "settings-link", "edited", None, false).unwrap_err().contains("Git metadata"));
        assert_eq!(std::fs::read(&config).unwrap(), original);
        let inside = repository.path().join("inside.txt");
        std::fs::write(&inside, "before").unwrap();
        symlink(&inside, repository.path().join("inside-link")).unwrap();
        save_checked_mode(repository.path(), "inside-link", "after", None, false).unwrap();
        assert_eq!(std::fs::read_to_string(inside).unwrap(), "after");
        assert!(repository.path().join("inside-link").is_symlink());
    }
    #[test]
    fn blame_rejects_oversized_input_before_git_output() {
        let temp = tempfile::tempdir().unwrap(); let file = temp.path().join("huge.txt");
        std::fs::File::create(&file).unwrap().set_len(PREVIEW_MAX as u64 + 1).unwrap();
        assert!(blame(temp.path(), "huge.txt", None, true).unwrap_err().contains("2 MB"));
        std::fs::write(&file, "x\n".repeat(100_000)).unwrap();
        // Exactly 100,000 newline-terminated lines pass preflight and reach Git.
        assert!(!blame(temp.path(), "huge.txt", None, true).unwrap_err().contains("100,000"));
        std::fs::write(file, "x\n".repeat(100_001)).unwrap();
        assert!(blame(temp.path(), "huge.txt", None, true).unwrap_err().contains("100,000"));
    }
    #[test]
    fn a_malformed_ignore_revs_list_falls_back_to_ordinary_blame() {
        let temp = tempfile::tempdir().unwrap(); let dir = temp.path();
        let git = |args: &[&str]| assert!(std::process::Command::new("git").args(args).current_dir(dir).status().unwrap().success());
        git(&["init", "-q"]); git(&["config", "user.email", "a@b.c"]); git(&["config", "user.name", "A"]);
        std::fs::write(dir.join("f.txt"), "one\ntwo\n").unwrap();
        git(&["add", "f.txt"]); git(&["commit", "-qm", "first"]);
        std::fs::write(dir.join(".git-blame-ignore-revs"), "deadbeef\n").unwrap();
        let lines = blame(dir, "f.txt", None, true).unwrap();
        assert_eq!(lines.len(), 2);
        assert_eq!(blame(dir, "f.txt", Some("HEAD"), true).unwrap().len(), 2, "historical blame still accepts a revision");
        assert!(blame(dir, "f.txt", Some("--contents=f.txt"), false).unwrap_err().contains("Choose a commit"), "revisions are never read as options");
    }
}

#[cfg(test)]
mod preview_batch_tests {
    use super::*;

    /// One `cat-file --batch` for both sides must read exactly what a `cat-file -s` and a `show`
    /// for each side read: contents byte for byte, a side the commit lacks as missing, a side over
    /// the limit as too large, and a folder the way `show` reads it.
    #[test]
    fn both_sides_from_one_batch_match_reading_each_side_alone() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        let checked = |args: &[&str]| { let out = run(dir, args); assert!(out.ok, "{args:?}: {}", out.message()); out.stdout.trim().to_owned() };
        for args in [&["init", "-q", "-b", "main"][..], &["config", "user.name", "Test"], &["config", "user.email", "test@example.com"], &["config", "commit.gpgsign", "false"], &["config", "core.autocrlf", "false"]] {
            checked(args);
        }
        std::fs::create_dir(dir.join("folder")).unwrap();
        std::fs::write(dir.join("folder/inside.txt"), "inside\n").unwrap();
        std::fs::write(dir.join("text.txt"), "one\ntwo\n").unwrap();
        std::fs::write(dir.join("binary.bin"), b"\0\x01\x02\nno newline at the end\r").unwrap();
        std::fs::write(dir.join("big.txt"), "x".repeat(5000)).unwrap();
        std::fs::write(dir.join("gone.txt"), "deleted later\n").unwrap();
        std::fs::write(dir.join("empty.txt"), "").unwrap();
        checked(&["add", "."]);
        checked(&["commit", "-q", "-m", "base"]);
        let base = checked(&["rev-parse", "HEAD"]);
        std::fs::write(dir.join("text.txt"), "one\nthree\n").unwrap();
        std::fs::write(dir.join("new.txt"), "added\n").unwrap();
        std::fs::remove_file(dir.join("gone.txt")).unwrap();
        checked(&["add", "-A"]);
        checked(&["commit", "-q", "-m", "change"]);
        let head = checked(&["rev-parse", "HEAD"]);
        let (base, head) = (base.as_str(), head.as_str());
        std::fs::write(dir.join("text.txt"), "one\nfour\n").unwrap();
        checked(&["add", "text.txt"]);

        let limit = 4096;
        let alone = |side: Option<(&str, &str)>| side.map_or(PreviewBytes::Missing, |(rev, file)| preview_contents(dir, rev, file, limit));
        // The old side (if any) and the new side, each a revision and a file.
        type Case<'a> = (Option<(&'a str, &'a str)>, (&'a str, &'a str));
        let cases: Vec<Case> = vec![
            (Some((base, "text.txt")), (head, "text.txt")),
            (Some((base, "new.txt")), (head, "new.txt")),
            (Some((base, "gone.txt")), (head, "gone.txt")),
            (Some((base, "binary.bin")), (head, "binary.bin")),
            (Some((base, "empty.txt")), (head, "empty.txt")),
            (Some((base, "big.txt")), (head, "big.txt")),
            (Some((base, "text.txt")), (head, "big.txt")),
            (Some((base, "folder")), (head, "text.txt")),
            (Some(("HEAD", "text.txt")), (":", "text.txt")),
            (Some((":", "text.txt")), (WORKDIR, "text.txt")),
            (None, (head, "text.txt")),
            (Some(("0000000000000000000000000000000000000000", "text.txt")), (head, "text.txt")),
        ];
        for (old, new) in cases {
            let expected = (alone(old), alone(Some(new)));
            assert_eq!(preview_sides(dir, old, new, limit), expected, "{old:?} {new:?}");
        }
        // The batch itself answers the common cases; only the unusual ones fall back.
        let answered = preview_batch(dir, &[format!("{base}:text.txt"), format!("{head}:gone.txt"), ":text.txt".into()], limit).expect("one batch");
        assert_eq!(answered, [PreviewBytes::Ready(b"one\ntwo\n".to_vec()), PreviewBytes::Missing, PreviewBytes::Ready(b"one\nfour\n".to_vec())]);
        assert!(preview_batch(dir, &[format!("{base}:big.txt")], limit).is_none(), "over the limit falls back");
        assert!(preview_batch(dir, &[format!("{base}:folder")], limit).is_none(), "a folder falls back");
        assert!(preview_batch(dir, &[format!("{base}:a\nb")], limit).is_none(), "a name with a newline falls back");
        // A very long missing name, echoed back by Git, doesn't stall the exchange.
        let long = format!("{head}:{}f", "folder/".repeat(12_000));
        let started = std::time::Instant::now();
        let answered = crate::read_jobs::scope_for(None, std::time::Duration::from_secs(20), || preview_batch(dir, &[long, format!("{head}:text.txt")], limit));
        assert_eq!(answered, Some(vec![PreviewBytes::Missing, PreviewBytes::Ready(b"one
three
".to_vec())]), "a long missing name");
        assert!(started.elapsed() < std::time::Duration::from_secs(10));
        // Sizes come first: Git is never asked for the contents of a side over the limit.
        let mut asked = Vec::new();
        let answer = format!("{} blob 5000\n", "a".repeat(40));
        assert!(batch_answers(&mut asked, answer.as_bytes(), &["x:big.txt".to_owned()], limit).is_none());
        assert_eq!(String::from_utf8(asked).unwrap(), "info x:big.txt\n", "no contents asked for");
    }
}
