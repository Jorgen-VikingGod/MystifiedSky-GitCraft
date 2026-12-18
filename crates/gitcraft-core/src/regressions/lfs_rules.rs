use super::{Action, Engine, fixture, git};
use std::fs;

#[test]
fn lfs_untrack_uses_the_local_pattern_and_source_file() {
    let folder = fixture("lfs-rule-");
    let d = folder.path();
    if !git::run(d, &["lfs", "version"]).ok { return; }
    fs::create_dir(d.join("sub")).unwrap();
    fs::write(d.join(".gitattributes"), "*.psd filter=lfs diff=lfs merge=lfs -text lockable\n*.keep filter=lfs\n").unwrap();
    fs::write(d.join("sub/.gitattributes"), "*.bin filter=lfs diff=lfs merge=lfs -text\n").unwrap();
    let rules = crate::manage::lfs_info(d).patterns;
    let engine = Engine::default();
    for (label, path) in [("*.psd", "x.psd"), ("sub/*.bin", "sub/x.bin")] {
        let pattern = rules.iter().find(|p| p.starts_with(label)).unwrap().clone();
        let attr = || git::run(d, &["check-attr", "filter", "--", path]).stdout;
        assert!(attr().contains(": lfs"));
        let result = engine.perform(&d.to_string_lossy(), Action::LfsUntrack { pattern: pattern.clone() });
        assert!(result.ok, "{}", result.message);
        assert!(attr().contains(": unspecified"));
        assert!(!engine.perform(&d.to_string_lossy(), Action::LfsUntrack { pattern }).ok);
    }
    assert_eq!(crate::manage::lfs_info(d).patterns, ["*.keep"]);
}
