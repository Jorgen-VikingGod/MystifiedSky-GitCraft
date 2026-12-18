use super::{fixture, git, head};
use crate::{files, prefs};
use std::fs;

#[test]
fn blame_copy_keeps_original_terminators() {
    let folder = fixture("copy-terminators-");
    let d = folder.path();
    for text in ["alpha\nbeta\n", "alpha\nbeta", "alpha\r\nbeta\r\n", "alpha\nbeta\r\nlast"] {
        fs::write(d.join("file.txt"), text).unwrap();
        let rows = files::blame(d, "file.txt", None, false).unwrap();
        assert_eq!(files::blame_text(&rows), text);
        assert_eq!(rows.len(), text.lines().count());
    }
}

#[test]
fn configured_file_text_matches_hunk_blame_and_clipboard() {
    // Isolate process-wide encoding settings from parallel repository tests.
    const CHILD: &str = "GITCRAFT_TEST_FILE_DECODING";
    if std::env::var_os(CHILD).is_none() {
        let result = std::process::Command::new(std::env::current_exe().unwrap())
            .args(["--exact", "regressions::decoded_text::configured_file_text_matches_hunk_blame_and_clipboard"])
            .env(CHILD, "1").output().unwrap();
        assert!(result.status.success(), "{}", String::from_utf8_lossy(&result.stdout));
        return;
    }
    let folder = fixture("decoded-text-");
    let d = folder.path();
    let configure = |encoding: &str| {
        let mut runtime = prefs::runtime();
        runtime.encodings.insert(d.to_string_lossy().into_owned(), encoding.to_owned());
        prefs::set_runtime(runtime);
    };
    let parent = head(d);
    configure("windows-1252");
    fs::write(d.join("note.txt"), b"caf\xe9\r\n").unwrap();
    assert!(git::file_diff(d, &git::DiffSource::Unstaged, "note.txt", true, None).iter().any(|row| row.text == "caf\u{e9}"));
    assert!(git::run(d, &["add", "note.txt"]).ok);
    assert!(git::run(d, &["commit", "-qm", "unicode"]).ok);
    let sha = head(d);
    let commit = git::DiffSource::Commit(sha.clone());
    for revision in [None, Some(parent.as_str())] {
        assert!(git::file_diff(d, &commit, "note.txt", false, revision).iter().any(|row| row.text == "caf\u{e9}"));
        assert!(git::diff_text_checked(d, &commit, "note.txt", revision, false).is_err());
    }
    let rows = files::blame(d, "note.txt", Some(&sha), false).unwrap();
    assert_eq!(rows[0].text, "caf\u{e9}");
    assert_eq!(files::blame_text(&rows), "caf\u{e9}\r\n");
    assert_eq!(files::file_text(d, "note.txt", Some(&sha)).unwrap(), "caf\u{e9}\r\n");

    for encoding in [encoding_rs::UTF_16LE, encoding_rs::UTF_16BE] {
        configure(encoding.name());
        // U+010A contains byte 0x0a but is not a line break.
        let text = "caf\u{e9} \u{10a}\r\nsecond\n";
        let bytes = prefs::encode(text, encoding, true).unwrap();
        fs::write(d.join("note.txt"), &bytes).unwrap();
        assert!(git::run(d, &["commit", "-qam", encoding.name()]).ok);
        let rows = files::blame(d, "note.txt", Some("HEAD"), false).unwrap();
        assert_eq!(rows.len(), 2);
        assert_eq!((rows[1].line, rows[1].text.as_str()), (2, "second"));
        assert_eq!(files::blame_text(&rows), text);
        assert_eq!(files::file_text(d, "note.txt", Some("HEAD")).unwrap(), text);
        configure("utf-8");
        fs::write(d.join("test.svg"), &bytes).unwrap();
        assert_eq!(files::file_text(d, "test.svg", None).unwrap(), text);
    }
}
