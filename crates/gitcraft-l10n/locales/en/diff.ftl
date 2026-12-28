# Diffs, the file editor, find and replace.
#
# English is the source text. See docs/TRANSLATING.md before changing a message:
# a changed meaning needs a new id, so translations of the old text are not kept.


## diff.rs

diff-unstaged = Unstaged
diff-staged = Staged
diff-working-folder = Working folder
diff-copy-previous-path = Copy previous path
diff-previous-path = Previous path
diff-copy-current-path = Copy current path
diff-current-path = Current path
# $size has one decimal, written with a point (1.5).
diff-size-gib = { $size } GiB
# $size has one decimal, written with a point (1.5).
diff-size-mib = { $size } MiB
# $size has one decimal, written with a point (1.5).
diff-size-kib = { $size } KiB
diff-size-bytes =
    { $count ->
        [one] { $count } byte
       *[other] { $count } bytes
    }
diff-cached-locally = Cached locally
diff-download-required = Download required
diff-git-lfs-status-unavailable = Git LFS status unavailable
diff-git-lfs-object = Git LFS object
diff-object = Object { $oid }
diff-object-2 = Object { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Install or enable Git LFS to recover the stored object.
diff-the-working-file-contains-a-pointer = The working file contains a pointer. Download the object before restoring it.
diff-gitcraft-could-not-verify-this-pointer = GitCraft could not verify this pointer against the staged and committed file. Check those versions and any Git LFS extensions.
diff-restore-the-working-file-to-replace = Restore the working file to replace its pointer with the cached contents.
diff-download-this-revisions-object-to-the = Download this revision's object to the local cache.
diff-the-object-is-available-in-the = The object is available in the cache for this revision.
diff-download-object = Download object
diff-restore-working-file = Restore working file
diff-reveal-working-file = Reveal working file
diff-file-exceeds-the-preview-limit = File exceeds the { $limit } preview limit
diff-binary-file = Binary file
diff-after = After
diff-before = Before
diff-load-preview-up-to-20-mib = Load preview (up to 20 MiB)
diff-the-file-no-longer-matches-the = The file no longer matches the encoding preview. Review the format again before saving.
diff-encoding = Encoding
diff-keep-current-encoding = Keep current encoding
# A text encoding choice. BOM is the byte order mark.
diff-utf-8-with-bom = UTF-8 with BOM
diff-line-endings = Line endings
diff-keep-normal-save-behavior = Keep normal save behavior
diff-convert-all-to-lf = Convert all to LF
diff-convert-all-to-crlf = Convert all to CRLF
# $old and $new are crlf, lf or mixed: the line breaks before and after.
diff-only-the-line-endings-changed =
    Only the line endings changed, from { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] mixed CRLF and LF
    } to { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] mixed CRLF and LF
    }. Every line is shown as unchanged.
diff-preview = Preview
diff-review-file-format = Review file format
diff-file-format-preview-unavailable = File format preview unavailable
# $editor_endings is LF or CRLF; the lines values describe line endings.
diff-file-format-summary =
    { $file }

    Repository decoder · { $decoder }
    New editor lines · { $editor_endings }

    On disk
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } byte
       *[other] { $original_bytes } bytes
    }

    After saving
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } byte
       *[other] { $output_bytes } bytes
    }
diff-preview-file-format = Preview file format
diff-save-reviewed-format = Save Reviewed Format
diff-the-editor-changed-review-the-file = The editor changed. Review the file format again.
diff-saved = Saved { $name }
diff-save-this-file-as-utf-8 = Save this file as UTF-8?
diff-the-current-encoding-cannot-represent-every = The current encoding cannot represent every character. The original file is unchanged. Convert this file to UTF-8 with a byte-order mark to preserve your text?
diff-save-as-utf-8 = Save as UTF-8
diff-some-bytes-could-not-be-decoded = Some bytes could not be decoded. Choose the correct repository encoding before editing.
diff-back-to-commit-details-esc = Back to commit details (Esc)
diff-back-to-comparison-esc = Back to comparison (Esc)
diff-back-to-working-changes-esc = Back to working changes (Esc)
diff-unstage-file = Unstage File
diff-stage-file = Stage File
diff-binary = Binary
diff-previous-change = Previous change
diff-next-change = Next change
diff-previous-change-shortcut = Previous change ({ $shortcut })
diff-next-change-shortcut = Next change ({ $shortcut })
diff-diff-view = Diff View
diff-file-view = File View
diff-hunk-view = Hunk View
diff-inline-view = Inline View
diff-split-view = Split View
diff-diff-display-settings = Diff display settings
diff-display = Display
diff-word-wrap = Word Wrap
# Beside the first line of a block of lines that moved. $line is its line number at the other place; clicking goes there.
diff-moved-to-line = Moved to line { $line }
diff-moved-from-line = Moved from line { $line }
diff-collapse-unchanged-lines = Collapse Unchanged Lines
# A row standing for unchanged lines folded away in the Inline and Split views; clicking it shows them.
diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Show 1 unchanged line
       *[other] Show { $count } unchanged lines
    }
diff-diff-options = Diff Options
diff-whitespace = Whitespace
diff-show-all-whitespace-changes = Show All Whitespace Changes
diff-ignore-whitespace-at-line-ends = Ignore Whitespace at Line Ends
diff-ignore-changes-in-indentation-and-spacing = Ignore Changes in Indentation and Spacing
diff-ignore-all-whitespace = Ignore All Whitespace
# Heading of the diff algorithms: how Git matches the lines of the two versions.
diff-line-matching = Line Matching
diff-algorithm-git-default = Git Default
# Myers, Patience and Histogram are the names of Git's diff algorithms.
diff-algorithm-myers = Myers
diff-algorithm-minimal = Minimal
diff-algorithm-patience = Patience
diff-algorithm-histogram = Histogram
# Beside a number: how many unchanged lines show around each change.
diff-context-lines = Context lines
diff-reset-diff-options = Reset Diff Options
diff-preview-the-markdown = Preview the Markdown
diff-show-the-markdown-code = Show the Markdown code
diff-find-in-file = Find in file
diff-lfs-locked-by-you = LFS locked by you
diff-another-user = another user
diff-lfs-locked-by = LFS locked by { $owner }
diff-could-not-verify-lfs-lock = Could not verify LFS lock
diff-checking-lfs-lock = Checking LFS lock…
diff-lfs-read-only = LFS read-only
diff-lock-file = Lock file
diff-edit-in-working-directory = Edit in Working Directory
diff-edit-this-file = Edit This File
diff-edit-the-working-folder-copy-of = Edit the working-folder copy of this file
diff-save-changes = Save Changes
diff-save-ctrl-s = Save (Ctrl+S)
diff-cancel = Cancel
diff-review-format = Review Format…
diff-blame = Blame
diff-history = History
diff-open-the-current-file-in-your = Open the current file in your configured editor
diff-open-working-copy = Open Working Copy
diff-this-file-does-not-exist-in = This file does not exist in the working directory.
diff-loading = Loading…
diff-this-diff-exceeded-the-hunk-limit = This diff exceeded the hunk limit. Showing the full comparison with file-level actions.
diff-find-in-modified = Find in Modified
diff-find-in-original = Find in Original
diff-comparing = Comparing…
diff-loading-diff = Loading diff…
diff-no-text-changes-to-show = No text changes to show.
# A button in a hunk's header of the Hunk view. $count is how many more lines it shows.
diff-show-unchanged-lines-above =
    { $count ->
        [one] Show 1 more unchanged line above
       *[other] Show { $count } more unchanged lines above
    }
# A button after the last hunk of the Hunk view. $count is how many more lines it shows.
diff-show-unchanged-lines-below =
    { $count ->
        [one] Show 1 more unchanged line
       *[other] Show { $count } more unchanged lines
    }
diff-stage-hunk = Stage Hunk
diff-stage-lines =
    { $count ->
        [one] Stage { $count } Line
       *[other] Stage { $count } Lines
    }
diff-discard-hunk = Discard Hunk
diff-discard-lines =
    { $count ->
        [one] Discard { $count } Line
       *[other] Discard { $count } Lines
    }
diff-stash-hunk = Stash Hunk
diff-stash-selected-lines = Stash Selected Lines
diff-unstage-hunk = Unstage Hunk
diff-unstage-lines =
    { $count ->
        [one] Unstage { $count } Line
       *[other] Unstage { $count } Lines
    }
diff-stash-lines =
    { $count ->
        [one] Stash { $count } Line
       *[other] Stash { $count } Lines
    }
diff-select-all-changes-in-hunk = Select All Changes in Hunk
diff-clear-line-selection = Clear Line Selection
diff-copy-lines =
    { $count ->
        [one] Copy { $count } Line
       *[other] Copy { $count } Lines
    }
# Copies the hunk as unified diff text: its @@ header and its lines with +, - or a space.
diff-copy-hunk = Copy Hunk
diff-revert-hunk-in-working-tree = Revert Hunk in Working Tree
diff-revert-lines-in-working-tree =
    { $count ->
        [one] Revert { $count } Line in Working Tree
       *[other] Revert { $count } Lines in Working Tree
    }
diff-apply-the-inverse-of-this-hunk = Apply the inverse of this hunk to your working directory
diff-discard-lines-confirm =
    { $count ->
        [one] Discard { $count } line?
       *[other] Discard { $count } lines?
    }
diff-discard-this-hunk = Discard this hunk?
diff-discard = Discard
diff-these-changes-are-removed-from-the = These changes are removed from the working folder. You can bring them back with Undo.
# What a screen reader says for the fold button in the margin. $action is fold or unfold; $line is the line number.
diff-fold-line =
    { $action ->
        [unfold] Unfold line { $line }
       *[fold] Fold line { $line }
    }
# What a screen reader says for a sticky line at the top of the file editor. $line is its line number.
diff-go-to-sticky-line = Go to line { $line }
diff-fold-all = Fold All
diff-unfold-all = Unfold All
diff-side-by-side = Side by side
# A picture comparison that slides the after picture over the before one behind a divider.
diff-swipe = Swipe
# A picture comparison that fades the after picture over the before one.
diff-onion-skin = Onion skin
# A picture comparison that highlights the pixels the two versions disagree on.
diff-difference = Difference
# The Image pane of a picture change, beside File and Diff.
diff-image-view = Image
# What a screen reader calls the swipe divider, and how to move and pan it.
diff-swipe-position = Swipe position
diff-swipe-how-to = Drag to move the divider, hold Shift and drag to pan, or focus it and use the arrow keys.
# Why the Swipe, Onion skin and Difference modes are off when one version of the picture is missing.
diff-needs-both-versions = Needs both versions
diff-fit = Fit
diff-actual-size = Actual size
diff-show-one-image-pixel-per-screen = Show one image pixel per screen pixel
diff-linked-zoom = Linked zoom
diff-after-opacity = After opacity
diff-drag-to-pan-both-images = Drag to pan both images
diff-drag-to-pan = Drag to pan
# How large a difference per colour channel still counts as unchanged in Difference mode.
diff-image-sensitivity = Sensitivity
diff-image-sensitivity-tip = How different a pixel must be to count as changed. Lower is stricter.
# Shown while the two versions of a picture are compared off the interface thread.
diff-comparing-images = Comparing images…
# How much of the picture changed: $count pixels of $percent per cent.
diff-image-pixels-changed =
    { $count ->
        [one] { $count } pixel changed ({ $percent } %)
       *[other] { $count } pixels changed ({ $percent } %)
    }
diff-images-identical = The images are identical.
diff-image-different-sizes = The images have different sizes; areas outside the overlap count as changed.
diff-image-compared-reduced = Compared at a reduced size.
diff-could-not-compare-images = Couldn't compare these images: { $error }
# Shown when a picture's pixels are too many to compare pixel by pixel.
diff-image-too-large = { $width } × { $height } pixels are too large to render
diff-no-image = No image
diff-loading-image = Loading image…
diff-could-not-preview-this-image = Could not preview this image

## editor_view.rs

diff-json-syntax-error = JSON syntax error. { $error }
# A switch in the Split view: both sides scroll together while it is on.
diff-synchronize-scrolling = Synchronize Scrolling
diff-resize-comparison-panes = Resize comparison panes
diff-original = Original
diff-modified = Modified
diff-cursor-undo = Cursor Undo
diff-cursor-redo = Cursor Redo
diff-copy-with-syntax-highlighting = Copy With Syntax Highlighting

## find.rs

diff-previous = Previous
diff-previous-match-shift-enter = Previous match (Shift+Enter)
diff-next = Next
diff-next-match-enter = Next match (Enter)
diff-match-case = Match case
diff-word = Word
diff-match-whole-word = Match whole word
diff-use-regular-expression = Use regular expression
diff-invalid-regular-expression = Invalid regular expression
diff-no-matches = No matches
diff-close-find = Close find
diff-go-to-line-hint = Line (1–{ $lines }) or line:column
diff-enter-a-line-from-1-to = Enter a line from 1 to { $lines }
diff-close-go-to-line = Close Go to Line
diff-open-a-text-file-to-go-to = Open a text file to go to a line
diff-replace = Replace
diff-show-replacement-controls = Show replacement controls
diff-replace-with = Replace with
diff-replace-match = Replace Match
diff-replace-all = Replace All
diff-the-result-would-be-larger-than = The result would be larger than 8 MiB, so nothing was replaced.

## preview_selection.rs

diff-copy = Copy
diff-select-all = Select All

## split_view.rs

diff-diff-overview = Diff overview
# The zoomed-out map of the file beside the editor, for screen readers.
diff-minimap = Minimap
diff-minimap-status = On the left, green marks additions, blue marks edits and red marks deletions. The two lanes on the right show staged changes first and unstaged changes second.

## git_gutter.rs

diff-gutter-staged = Staged change. Right-click to unstage its hunk.
diff-gutter-unstaged = Unstaged change. Right-click for hunk actions.
diff-gutter-hunk = Hunk { $number }

## unicode_highlight.rs

diff-more-unicode-characters-in-this-file = More Unicode characters in this file. Showing the first 1,000 matches.
diff-invisible-unicode-character-u = Invisible Unicode character U+{ $code }
diff-unicode-character-u-resembles = Unicode character U+{ $code } resembles { $other }
diff-unicode-character-u-resembles-u = Unicode character U+{ $code } resembles U+{ $other }

diff-outline = Outline
diff-filter-symbols = Filter declarations and headings
diff-outline-empty = No matching declarations or headings.
diff-outline-limit = Showing results from the first { $count } entries.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = All Lines
diff-search-deletions = Removed Lines
diff-search-additions = Added Lines
diff-search-context = Unchanged Lines
diff-inline-blame = Inline Blame
diff-inline-blame-paused = Inline blame is paused while this file has unsaved edits.
diff-inline-blame-stale = Blame no longer matches this file. Refresh the diff to try again.
diff-json-compare = Compare JSON Values
diff-json-invalid = Both versions must contain valid JSON. Use the text diff to review these changes.
diff-json-same = The parsed JSON values match. Check the text diff for duplicate keys and differences in number precision.
diff-json-shortened = ... Open the text diff to review the remaining changes.
diff-json-result =
    Each path shows the previous value (-) and new value (+). Arrays use position. Duplicate keys use the last value.

    { $changes }
diff-external-update = The file changed outside GitCraft or could not be verified. Check the disk version before saving.
diff-copy-unsaved = Copy Unsaved Text
diff-reload-working = Reload from Disk
diff-format-buffer = Format with External Tool
diff-formatter-error = Formatting failed
diff-formatter-unchanged = The formatter returned the same text.
diff-formatter-title = Preview Formatted Text
diff-formatter-review = Review the formatted text. Applying it changes the draft. Save separately to write the file.
diff-formatter-apply = Apply to Draft
diff-formatter-final-newline = final newline present
diff-formatter-no-final-newline = no final newline
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Current line endings: { $details }
diff-formatter-endings-after = Formatted line endings: { $details }
diff-ignore-blank-lines = Ignore Changes to Blank Lines
diff-character-marks = Highlight Changed Characters Within Words
diff-recovery-found = GitCraft found an unsaved draft for this file. Restoring it leaves the file on disk unchanged.
diff-recovery-restore = Restore Draft
diff-recovery-remove = Delete Saved Draft
diff-recovery-unavailable = Draft backup is unavailable. Another window may be editing this file, or the backup could not be written.
diff-recovery-conflict = The file on disk has changed. Copy the text below before closing this draft. GitCraft will keep the disk version.
diff-recovery-loading = Checking for an unsaved draft...
diff-recovery-cleanup = GitCraft could not remove the backup. Reopen the file to review the saved draft or try deleting it again.
diff-recovery-retry = Retry Draft Backup
diff-structure-title = Structure changes in { $file }
diff-structure-limit = Compare files up to 1 MiB per version.
diff-compare-toml = Compare TOML Values
diff-compare-json-lines = Compare JSON Lines
diff-compare-blocks = Compare Declarations
diff-json-lines-invalid = Each line in both files must contain one JSON value.
diff-json-lines-result =
    The first path number is the record index, starting at zero. Previous values use - and new values use +. Duplicate keys use the last value.

    { $changes }
diff-toml-limit = There are too many TOML entries or their paths are too long. Use the text diff instead.
diff-toml-invalid = Both versions must contain valid TOML.
diff-toml-same = The parsed TOML values match. Comments and key order are ignored.
diff-toml-result =
    Each path shows the previous value (-) and new value (+). Array indexes start at zero.

    { $changes }
diff-structure-source-limit = Compare up to 20,000 lines per version with at most 2,000 bytes per line.
diff-structure-no-blocks = No named blocks were recognized. Check the text diff.
diff-structure-order = The order of declarations changed.
diff-structure-other = Text or layout outside the recognized blocks changed.
diff-structure-same-blocks = The recognized declarations match. Check the text diff for details.
diff-structure-blocks =
    Previous (-) and new (+) line ranges for changed declarations. This summary recognizes named blocks with an opening brace on the declaration line. It compares their text, including formatting.

    { $changes }

diff-hunk-only-line-endings =
    Only the line endings changed, from { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] mixed CRLF and LF
    } to { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] mixed CRLF and LF
    }.
