//! Submodule helpers parse pathspecs in a separate Git process.
use super::{git, Engine, Path};
use std::collections::BTreeSet;

impl Engine {
    pub(super) fn submodule_paths<'a>(&self, dir: &Path, command: &[&str], paths: impl IntoIterator<Item = &'a str>) -> git::GitOut {
        // Some Git versions drop the global --literal-pathspecs setting in git-submodule.
        // Pass the magic with each path, without the global flag that would quote the magic itself.
        let specs: Vec<_> = paths.into_iter().map(|path| format!(":(literal){path}")).collect();
        let mut args = vec!["submodule"];
        args.extend_from_slice(command);
        args.push("--");
        args.extend(specs.iter().map(String::as_str));
        self.logged_git(dir, &args)
    }

    pub(super) fn remove_submodule_path(&self, dir: &Path, path: &str) -> git::GitOut {
        if !dir.join(".gitmodules").symlink_metadata().is_ok_and(|metadata| metadata.is_file()) {
            return git::GitOut::failed(tr!("core-system-gitmodules-must-be-a-regular-file"));
        }
        let name = match crate::manage::submodule_entry(dir, path) {
            Ok((name, _)) => name,
            Err(error) => return git::GitOut::failed(&error),
        };
        // Git rm stages .gitmodules. Do not include unrelated unstaged edits in that update.
        if !git::run(dir, &["diff", "--quiet", "--", ".gitmodules"]).ok {
            return git::GitOut::failed(tr!("core-git-submodule-config-dirty"));
        }
        let deinit = self.submodule_paths(dir, &["deinit"], [path]);
        if !deinit.ok {
            return deinit;
        }
        let removed = self.git(dir, &["rm", "--", path]);
        if !removed.ok {
            return removed;
        }

        // Git 2.45's section removal can miss a quoted name containing ']'. Git's key
        // operations still match exactly, including when one module name prefixes another.
        for scope in [&["--local"][..], &["--file", ".gitmodules"][..]] {
            if scope[0] == "--file" && !dir.join(".gitmodules").exists() {
                continue;
            }
            let mut command = vec!["config"];
            command.extend_from_slice(scope);
            let mut read = command.clone();
            read.extend(["--null", "--name-only", "--list"]);
            let keys = git::run(dir, &read);
            if !keys.ok {
                return keys;
            }
            let keys: BTreeSet<_> = keys
                .stdout
                .split_terminator('\0')
                .filter(|key| {
                    key.strip_prefix("submodule.").and_then(|rest| rest.rsplit_once('.')).is_some_and(|(module, _)| module == name)
                })
                .collect();
            if keys.is_empty() {
                continue;
            }
            if scope[0] == "--file" && !git::run(dir, &["diff", "--quiet", "--", ".gitmodules"]).ok {
                return git::GitOut::failed(tr!("core-git-submodule-config-dirty"));
            }
            for key in keys {
                let mut unset = command.clone();
                unset.extend(["--unset-all", key]);
                let result = self.git(dir, &unset);
                if !result.ok {
                    return result;
                }
            }
            if scope[0] == "--file" {
                return self.git(dir, &["add", "--", ".gitmodules"]);
            }
        }
        removed
    }
}
