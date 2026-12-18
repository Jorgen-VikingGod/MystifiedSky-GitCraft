use super::{Action, Engine, fixture, git};
use std::fs;

#[test]
fn literal_ignore_overrides_a_later_exception_and_remains_idempotent() {
    let folder = fixture("ignore-exception-");
    let d = folder.path();
    fs::write(d.join(".gitignore"), "/cache.log\n!/cache.log\n").unwrap();
    fs::write(d.join("cache.log"), "data").unwrap();
    let visible = || !git::run(d, &["check-ignore", "--", "cache.log"]).ok;
    assert!(visible());
    assert!(crate::manage::ignore(d, "/cache.log").unwrap());
    assert!(!visible());
    assert!(!crate::manage::ignore(d, "/cache.log").unwrap());
}

#[test]
fn refused_untrack_never_creates_or_changes_the_ignore_file() {
    let folder = fixture("ignore-staged-");
    let d = folder.path();
    fs::write(d.join("file.txt"), "staged\n").unwrap();
    assert!(git::run(d, &["add", "file.txt"]).ok);
    fs::write(d.join("file.txt"), "working\n").unwrap();
    let ignore = || Engine::default().perform(&d.to_string_lossy(), Action::Ignore {
        pattern: "/file.txt".into(), untrack: vec!["file.txt".into()],
    });
    assert!(!ignore().ok);
    assert!(!d.join(".gitignore").exists());
    fs::write(d.join(".gitignore"), "keep\n").unwrap();
    assert!(!ignore().ok);
    assert_eq!(fs::read_to_string(d.join(".gitignore")).unwrap(), "keep\n");
    assert_eq!(git::run(d, &["show", ":file.txt"]).stdout, "staged\n");
    assert_eq!(fs::read_to_string(d.join("file.txt")).unwrap(), "working\n");
}

#[test]
fn extension_ignore_only_untracks_the_selected_path() {
    let folder = fixture("ignore-extension-");
    let d = folder.path();
    fs::write(d.join("other.txt"), "keep\n").unwrap();
    assert!(git::run(d, &["add", "other.txt"]).ok);
    let result = Engine::default().perform(&d.to_string_lossy(), Action::Ignore {
        pattern: "*.txt".into(), untrack: vec!["file.txt".into()],
    });
    assert!(result.ok, "{}", result.message);
    assert!(result.message.contains("file.txt"));
    assert_eq!(git::run(d, &["ls-files"]).stdout, "other.txt\n");
    assert!(git::run(d, &["check-ignore", "--", "future.txt"]).ok);
}
