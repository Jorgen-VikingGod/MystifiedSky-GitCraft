use super::{fixture, head};
use crate::actions::{Action, Engine};
use crate::{files, git};
use std::{fs, path::Path};

fn run(dir: &Path, args: &[&str]) -> String {
    let out = git::run(dir, args);
    assert!(out.ok, "{args:?} {}", out.message());
    out.stdout
}

#[test]
fn history_and_file_pages_are_utf8_regardless_of_log_encoding() {
    let folder = fixture("history-encoding");
    let dir = folder.path();
    let first = head(dir);
    fs::write(dir.join("file.txt"), "next\n").unwrap();
    run(dir, &["commit", "-am", "résumé"]);
    for encoding in ["ISO-8859-1", "UTF-16"] {
        run(dir, &["config", "i18n.logOutputEncoding", encoding]);
        let data = git::load_view_checked(dir, 1, &git::RefView::default()).unwrap();
        assert_eq!(data.commits.len(), 1);
        assert_eq!(data.commits[0].summary, "résumé");
        let (page, _) = git::history_page(dir, &data.history_revs, 1, 1, &git::HistoryFilter::default()).unwrap();
        assert_eq!(page[0].sha, first);
        let files = files::file_history_page(dir, "file.txt", None, 10).unwrap();
        assert_eq!(files.entries.len(), 2);
        assert_eq!(files.entries[0].commit.summary, "résumé");
        let details = crate::session::commit_details(dir.to_str().unwrap(), &head(dir)).unwrap();
        assert_eq!(details.summary, "résumé");
        assert_eq!(crate::rewrite::rebase_commits(dir, &first).unwrap()[0].summary, "résumé");
    }
}

#[test]
fn file_history_and_stats_include_root_with_log_show_root_disabled() {
    let folder = fixture("history-root");
    let dir = folder.path();
    run(dir, &["config", "log.showRoot", "false"]);
    let page = files::file_history_page(dir, "file.txt", None, 10).unwrap();
    assert_eq!(page.entries.len(), 1);
    let stats = files::stats(dir, &[head(dir)]).unwrap();
    assert_eq!((stats[0].files, stats[0].added, stats[0].deleted), (1, 1, 0));
}

#[test]
fn conflicted_file_is_listed_only_once_in_history_pickers() {
    let folder = fixture("history-index");
    let dir = folder.path();
    run(dir, &["switch", "-c", "other"]);
    fs::write(dir.join("file.txt"), "other\n").unwrap();
    run(dir, &["commit", "-am", "other"]);
    run(dir, &["switch", "main"]);
    fs::write(dir.join("file.txt"), "main\n").unwrap();
    run(dir, &["commit", "-am", "main"]);
    assert!(!git::run(dir, &["merge", "other"]).ok);
    assert_eq!(run(dir, &["ls-files", "--unmerged"]).lines().count(), 3);
    assert_eq!(files::tracked_files(dir).unwrap(), ["file.txt"]);
}

#[test]
fn combined_search_matches_greek_final_sigma_without_folding_content() {
    let folder = fixture("history-sigma");
    let dir = folder.path();
    fs::write(dir.join("file.txt"), "Needle\n").unwrap();
    run(dir, &["-c", "user.name=Στέλιος", "commit", "-am", "edit"]);
    for mode in ["regex", "text"] {
        for (text, count) in [("Needle", 1), ("needle", 0)] {
            let filter = git::HistoryFilter {
                author: Some("ΣΤΈΛΙΟΣ".into()), text: Some(text.into()), mode: Some(mode.into()),
                ..Default::default()
            };
            assert_eq!(git::history_page(dir, &[head(dir)], 0, 10, &filter).unwrap().0.len(), count);
        }
    }
}

#[test]
fn amend_with_unchanged_prefill_preserves_continuation_and_indent() {
    let folder = fixture("amend-layout");
    let dir = folder.path();
    let original = "subject\ncontinued\n\n    code\n    more";
    run(dir, &["commit", "--allow-empty", "-m", original]);
    for (contents, strip_comments) in [("new revision", false), ("another revision", true)] {
        fs::write(dir.join("file.txt"), contents).unwrap();
        run(dir, &["add", "file.txt"]);
        let (summary, description) = git::last_commit_message(dir);
        let result = Engine::default().perform(dir.to_str().unwrap(), Action::Commit {
            summary, description, stage_all: false, amend: true, skip_hooks: false, strip_comments, sign_off: false,
        });
        assert!(result.ok, "{}", result.message);
        assert_eq!(run(dir, &["log", "-1", "--format=%B"]).trim_end_matches('\n'), original);
        assert_eq!(run(dir, &["show", "HEAD:file.txt"]), contents);
    }
}
