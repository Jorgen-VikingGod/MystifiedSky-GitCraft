# Commands (the command palette and keyboard shortcuts) and context menus.
#
# English is the source text. See docs/TRANSLATING.md before changing a message:
# a changed meaning needs a new id, so translations of the old text are not kept.


## commands.rs

commands-select-a-commit-before-creating-a = Select a commit before creating a tag.
commands-git-signs-all-tags = Git signs all tags
commands-git-signs-annotated-tags = Git signs annotated tags
commands-git-tag-signing-is-off = Git tag signing is off
commands-gits-default-key = Git's default key
commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Signing on open · { $signing }
commands-the-local-branch-is-no-longer = The local branch { $name } is no longer available.
commands-has-no-upstream-branch-configured = { $name } has no upstream branch configured.
commands-the-upstream-is-missing-locally-fetch = The upstream { $upstream } is missing locally. Fetch its remote or update the branch's upstream.
commands-unresolved-gitlink-conflict = Unresolved gitlink conflict
commands-no-checkout = No checkout
commands-checkout-has-local-changes = Checkout has local changes
commands-checkout-is-clean = Checkout is clean
commands-checkout-status-unavailable = Checkout status unavailable
commands-path-configured-url-recorded-in-parent =
    Path  { $file }
    Configured URL  { $url }

    Recorded in parent HEAD  { $recorded }
    Staged in parent index  { $staged }
    Checked out  { $checked_out }
    { $status }
commands-submodule-details = Submodule details
commands-leave-empty-to-inspect-only = Leave empty to inspect only
commands-new-remote-url = New remote URL
commands-close = Close
commands-review-url-change = Review URL Change
commands-git-will-also-synchronize-the-remote = Git will also synchronize the remote URL for this registered submodule.
commands-git-will-use-the-new-url = Git will use the new URL the next time this submodule is initialized.
commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Current
    { $url }

    New
    { $new_url }

    { $sync }
    The recorded revision and working files stay as they are.
commands-review-submodule-url-change = Review submodule URL change
commands-update-url = Update URL
commands-copied-to-clipboard = Copied to clipboard
# $kind is what the name is for: branch or tag.
commands-name-already-exists =
    { $kind ->
        [branch] The branch { $name } already exists.
       *[tag] The tag { $name } already exists.
    }
commands-create-branch-2 = Create branch
commands-create-branch-here = Create branch here
commands-branch-name = Branch name
commands-create-annotated-tag = Create annotated tag
commands-create-tag-2 = Create tag
commands-reading-the-target-commit-and-tag = Reading the target commit and tag signing settings…
commands-annotation-message = Annotation message
commands-annotation-message-optional = Annotation message (optional)
commands-tag-name = Tag name
commands-enter-an-annotation-message = Enter an annotation message.
commands-new-branch-name = New branch name
commands-rename = Rename { $name }
commands-rename-2 = Rename
commands-create-branch-from-stash = Create branch from stash
commands-stash-changes-and-keep-staged = Stash changes and keep staged
commands-stash-untracked-files-only-2 = Stash untracked files only
commands-stash-changes = Stash changes
commands-stash-title-optional = Stash title (optional)
commands-set-an-upstream-branch-before-pulling = Set an upstream branch before pulling.
commands-choose-the-remote-branch-this-local = Choose the remote branch this local branch should pull from.
commands-choose-upstream = Choose upstream
commands-set-an-upstream-branch = Set an upstream branch?
commands-compare-with-upstream = Compare with upstream
commands-reading-the-local-and-upstream-branch = Reading the local and upstream branch tips…
commands-fetch-a-remote-to-list-its = Fetch a remote to list its branches.
commands-stop-tracking = Stop tracking
commands-remote-branch-2 = Remote branch
commands-choose-an-upstream-for = Choose an upstream for { $branch }.
commands-authors = Authors
commands-name-or-email-one-per-line = Name or email, one per line
commands-committer-date-from-utc = Committer date from (UTC)
commands-committer-date-through-utc = Committer date through (UTC)
commands-file-or-folder-path = File or folder path
commands-changes-containing = Changes containing
commands-added-or-removed-lines-matching-a = Added or removed lines matching a regular expression
commands-added-or-removed-text = Added or removed text
commands-content-search = Content search
commands-filter-commit-history = Filter commit history
commands-search-the-selected-branches-across-their = Search the selected branches across their full history. Enter one author per line to match any of them.
commands-save-filter = Save filter…
commands-enter-at-least-one-history-filter = Enter at least one history filter before saving.
commands-saved-filters = Saved filters…
commands-apply-filters = Apply filters
commands-filter-name = Filter name
commands-save-and-apply = Save and apply
commands-save-history-filter = Save history filter
commands-enter-a-filter-name-of-1 = Enter a filter name of 1 to 80 characters.
commands-that-name-already-exists-choose-another = That name already exists. Choose another name or remove the saved filter.
commands-saved-filter = Saved filter
commands-filters-are-saved-for-this-repository = Filters are saved for this repository.
commands-saved-history-filters = Saved history filters
commands-delete-saved-filter = Delete saved filter
commands-apply-filter = Apply filter
commands-remote-details = Remote details · { $name }
commands-reading-remote-destinations = Reading remote destinations…
commands-fetch = Fetch
commands-tracking-branches = Tracking branches
commands-no-local-branches-track-this-remote = No local branches track this remote.
commands-current = Current
commands-tracks = tracks
commands-missing-locally = Missing locally
commands-edit-remote = Edit Remote
commands-fetch-url = Fetch URL
commands-name = Name
commands-push-url = Push URL
commands-use-gits-configured-default = Use Git's configured default
commands-save = Save
commands-enter-a-fetch-url = Enter a fetch URL.
commands-remove = Remove { $name }?
commands-remove-2 = Remove
commands-the-remote-and-its-remote-tracking = The remote and its remote-tracking branches are removed from this repository. Nothing on the server changes.
commands-create-a-new-branch-from = Create a new branch from { $start }
commands-create-this-as-a-new-branch = Create this as a new branch from the checked-out commit
commands-folder-for-the-worktree = Folder for the worktree
commands-branch = Branch
commands-existing-branch-or-a-new-branch = existing branch, or a new branch name
commands-a-worktree-is-a-second-working = A worktree is a second working folder for the same repository, with its own branch checked out.
commands-create-worktree = Create Worktree
commands-checking-the-folder-and-branch = Checking the folder and branch…
commands-worktree-already-exists = Worktree already exists
commands-edit-details = Edit Details
commands-open-worktree = Open Worktree
commands-lock = Lock
commands-lock-worktree = Lock worktree
commands-message-optional = Message (optional):
commands-checking-the-folder-and-its-git = Checking the folder and its Git status…
commands-review-worktree-removal = Review worktree removal
commands-could-not-check-worktree = Could not check worktree
commands-this-worktree-is-locked-unlock-it =
    This worktree is locked. Unlock it from the Worktrees menu before removing it.

    { $path }
commands-worktree-is-locked = Worktree is locked
commands-the-worktree-folder-is-missing-only =
    The worktree folder is missing. Only its stale registration will be removed.

    { $path }
commands-the-git-link-is-missing-the =
    The Git link is missing. The folder and its files will be kept.

    { $path }
commands-unresolved-conflicts = { " " }· Unresolved conflicts
commands-staged-unstaged-untracked-deleting-these-changes =
    { $staged } staged · { $unstaged } unstaged · { $untracked } untracked{ $conflicts }

    Deleting these changes requires a separate Force Remove confirmation.
commands-no-staged-unstaged-or-untracked-changes = No staged, unstaged, or untracked changes. The folder and its files, including ignored files, will be deleted.
commands-remove-registration = Remove Registration
commands-remove-worktree = Remove Worktree
commands-remove-worktree-2 = Remove worktree?
commands-the-branch-will-be-kept =
    { $intro }

    The branch will be kept.
commands-also-delete-the-branch = Also delete the branch { $branch }
commands-also-delete-from-the-remote = Also delete { $upstream } from the remote
commands-save-or-discard-open-editor-changes = Save or discard open editor changes in the worktree before removing it.
commands-local-branch-will-also-be-deleted =
    { "" }

    Local branch { $branch } will also be deleted.
commands-remote-branch-will-also-be-deleted = { " " }Remote branch { $remote_branch } will also be deleted.
commands-this-worktree-has-local-changes-force =
    This worktree has local changes. Force removal permanently deletes the folder and all files at:

    { $path }

    Staged changes, unstaged changes, untracked files, and ignored files in this folder will be lost. Commit or back up anything you want to keep before continuing.{ $branches }
commands-force-remove = Force Remove
commands-force-remove-worktree = Force remove worktree?
commands-path = Path
commands-remote-url = Remote URL
commands-reading-revisions-and-working-tree = Reading revisions and working tree…
commands-initialize-gitflow = Initialize Gitflow
commands-update-gitflow-config = Update Gitflow Config
commands-main-master = Main/Master
commands-develop = Develop
commands-feature-prefix = Feature prefix
commands-release-prefix = Release prefix
commands-hotfix-prefix = Hotfix prefix
commands-version-tag-prefix = Version Tag prefix
commands-changing-these-prefixes-will-cause-any = Changing these prefixes will cause any existing branches with different prefixes to be ignored by Gitflow.
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-name =
    { $kind ->
        [feature] Feature name
        [release] Release version
       *[hotfix] Hotfix version
    }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-start =
    { $kind ->
        [feature] Start Feature
        [release] Start Release
       *[hotfix] Start Hotfix
    }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-finish-named =
    { $kind ->
        [feature] Finish Feature · { $name }
        [release] Finish Release · { $name }
       *[hotfix] Finish Hotfix · { $name }
    }
commands-delete-branch = Delete branch
commands-tag-message = Tag message
commands-tag-message-2 = tag message
commands-review-finish = Review Finish
commands-gitflow-finish-unavailable = Gitflow finish unavailable
commands-review-gitflow-finish = Review Gitflow finish · { $name }
commands-source =
    Source · { $branch }
    { $sha }
commands-previously-merged-into =
    { "" }

    Previously merged into { $branch }
commands-merge-into =
    { "" }

    Merge into { $branch }
    { $sha }
# $kind is the Gitflow branch type: feature, release or hotfix.
commands-gitflow-finish =
    { $kind ->
        [feature] Finish Feature
        [release] Finish Release
       *[hotfix] Finish Hotfix
    }
commands-reuse-tag-at =
    { "" }
    Reuse tag { $tag } at { $existing }
commands-create-annotated-tag-on-the-merge =
    { "" }
    Create annotated tag { $tag } on the merge result.
commands-delete-the-source-branch-after-the =
    { "" }

    Delete the source branch after the merges succeed.
commands-keep-the-source-branch =
    { "" }

    Keep the source branch.
commands-optimize-local-git-data-rebuild-the = Optimize local Git data, rebuild the commit graph, or clean up stale remote-tracking branches.
commands-run-garbage-collection = Run garbage collection
commands-run-git-garbage-collection = Run Git garbage collection?
commands-git-may-remove-unreachable-objects-according = Git may remove unreachable objects according to its configured expiry. Named branches, tags, and stash entries stay available.
commands-run-maintenance = Run maintenance
commands-write-commit-graph = Write commit graph
commands-fetch-and-prune-remotes = Fetch and prune remotes
commands-add-a-remote-before-fetching-history = Add a remote before fetching history.
commands-fetch-500-more-commits = Fetch 500 more commits
commands-fetch-all-history = Fetch all history
commands-download-filtered-objects = Download filtered objects
commands-this-repository-already-has-complete-history = This repository already has complete history.
commands-choose-how-much-to-download-full = Choose how much to download. Full history or filtered objects can be large.
commands-no-discarded-changes-to-recover = No discarded changes to recover.
commands-backup = Backup
commands-recover-discarded-changes = Recover discarded changes
commands-restores-the-files-and-staging-from = Restores the files and staging from this backup. If your current changes overlap, Git may refuse the restore or report conflicts.
commands-restore = Restore
commands-after = After
commands-before = Before
commands-compare = Compare
commands-compare-two-versions-of-a-series = Compare two versions of a series of commits, such as before and after a rebase.
commands-no-commits-to-compare = No commits to compare.
commands-compare-commit-ranges-2 = Compare commit ranges: { $before } → { $after }
commands-search-the-last-200-entries = Search the last 200 entries
commands-pattern-for-example-psd-or-assets = Pattern (for example *.psd or assets/**)
commands-track = Track
commands-track-with-git-lfs = Track with Git LFS
commands-checking-the-local-cache = Checking the local cache...
commands-git-lfs-cache = Git LFS cache
commands-git-lfs-found-no-cached-objects = Git LFS found no cached objects eligible for cleanup.
commands-git-lfs-found-cached-totaling-older =
    { $path }

    Git LFS found { $count ->
        [one] { $count } cached object
       *[other] { $count } cached objects
    } totaling { $size }. Older revisions may need to download these files again.
commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } has no Git LFS batch endpoint to verify these backups. The cache can be reviewed here.
commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Before clearing the cache, Git LFS checks that every candidate is backed up on { $remote }. If verification fails, the cleanup stops.
commands-review-git-lfs-cache-cleanup-2 = Review Git LFS cache cleanup
commands-verify-and-prune = Verify and prune

## ctxmenu.rs

commands-more-actions = More actions
commands-reset-to-this-commit = Reset { $branch } to this commit
commands-soft-keep-all-changes = Soft - keep all changes
commands-mixed-keep-working-copy-but-reset = Mixed - keep working copy but reset index
commands-hard-discard-all-changes = Hard - discard all changes
commands-reset-to-this-commit-2 = Reset { $branch } to this commit?
commands-hard-reset-throws-away-all-uncommitted = Hard reset throws away all uncommitted changes. Undo can move the branch back, but cannot restore discarded work.
commands-reset-hard = Reset Hard
commands-fast-forward-to = Fast-forward { $branch } to { $to }
commands-merge-into-2 = Merge { $branch } into { $into }
commands-rebase-onto = Rebase { $branch } onto { $onto }
commands-push-2 = Push { $branch }
commands-move-to-without-a-merge-commit = Move { $branch } to { $to } without a merge commit.
commands-merge-into-git-fast-forwards-when = Merge { $branch } into { $into }. Git fast-forwards when possible.
commands-replay-s-commits-on-top-of = Replay { $branch }'s commits on top of { $onto }.
commands-send-to-its-configured-push-destination = Send { $branch } to its configured push destination.
commands-runs-in = { " " }Runs in { $worktree }.
commands-checks-out-in-this-worktree = { " " }Checks out { $branch } in this worktree.
commands-updates-the-current-worktree = { " " }Updates the current worktree.
commands-one-of-the-selected-refs-is = One of the selected refs is no longer available.
commands-one-of-the-selected-branches-changed = One of the selected branches changed. Review the current branches and try again.
commands-check-out-or-first-to-merge = Check out { $target } or { $source } first to merge or rebase them.
commands-start-a-pull-request-from-into = Start a pull request from { $source } into { $into }
commands-open-the-pull-request-form-with = Open the pull request form with these branches selected.
commands-branch-actions-2 = Branch Actions…
commands-checkout-2 = Checkout { $name }
commands-open-worktree-for = Open worktree for { $name }
commands-squash-merge-into = Squash merge { $branch } into { $into }
commands-interactive-rebase-onto = Interactive Rebase { $branch } onto { $onto }
commands-push-3 = Push { $name }
commands-compare-with-upstream-2 = Compare with upstream · { $upstream }
commands-pull-fast-forward-only = Pull { $name } (fast-forward only)
commands-start-a-pull-request-from = Start a pull request from { $name }
commands-the-hosting-service = the hosting service
commands-view-pull-request-on = View pull request #{ $number } on { $host }
commands-copy-link-for-pull-request = Copy link for pull request #{ $number }
commands-explain-branch-changes-preview = Explain Branch Changes (Preview)
commands-set-upstream-now-deleted = Set Upstream (now { $upstream }, deleted)
commands-set-upstream-now = Set Upstream (now { $upstream })
commands-create-worktree-from = Create worktree from { $name }
commands-rename-commit = Rename commit
commands-create-tag-here = Create tag here
commands-remove-worktree-and-delete = Remove worktree and delete { $name }…
commands-delete = Delete { $name }
commands-delete-2 = Delete { $n }?
commands-delete-3 = Delete
commands-the-branch-label-is-removed-you = The branch label is removed. You can undo this with Undo.
commands-delete-and = Delete { $branch } and { $upstream }…
commands-delete-and-2 = Delete { $branch } and { $upstream }?
commands-the-local-branch-is-removed-undo = The local branch is removed (Undo restores it) and { $upstream } is deleted on the remote server for everyone.
commands-delete-both = Delete Both
commands-delete-from-the-remote = Delete { $branch } from the remote?
commands-this-removes-the-branch-on-the = This removes the branch on the remote server for everyone.
commands-hide-in-the-graph = Hide in the graph
commands-show-in-the-graph = Show in the graph
commands-solo = Solo
commands-stop-soloing-this-branch = Stop soloing this branch
commands-pin-to-left = Pin to Left
commands-unpin-from-left = Unpin from Left
commands-stop-soloing-all-branches = Stop soloing all branches
commands-copy-branch-name = Copy branch name
commands-copy-commit-sha = Copy commit sha
commands-copy-link-to-branch = Copy link to branch
commands-checkout-the-commit-at = Checkout the commit at { $name }
commands-stop-solo = Stop Solo
commands-show-annotation = Show annotation
commands-this-tag-has-no-annotation = This tag has no annotation.
commands-push-to-remote = Push { $name } to remote
commands-delete-from-remote = Delete { $name } from remote
commands-delete-from = Delete { $tag } from { $remote }?
commands-delete-remote-tag = Delete Remote Tag
commands-this-deletes-the-tag-on-the = This deletes the tag on the remote for everyone. Your local tag is kept.
commands-delete-locally = Delete { $name } locally
commands-copy-tag-name = Copy tag name
commands-copy-link-to-this-tag = Copy link to this tag
commands-cherry-pick-commit = Cherry pick commit
commands-revert-commit = Revert commit
commands-relative-to-parent = Relative to parent { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } relative to parent { $number }?
commands-cherry-pick-merge-against-parent = Apply the merge's changes compared with parent { $number } ({ $parent }).
commands-revert-merge-against-parent = Undo the merge's changes compared with parent { $number } ({ $parent }).
commands-cherry-pick = Cherry Pick
commands-revert = Revert
commands-bisect = Bisect
commands-mark-this-commit-good = Mark this commit good
commands-mark-this-commit-bad = Mark this commit bad
commands-skip-this-commit = Skip this commit
commands-start-bisect-here-bad = Start bisect here (bad)
commands-known-good-commit-branch-or-tag = Known-good commit, branch, or tag
commands-start-bisect = Start bisect
commands-squash-commits =
    { $count ->
        [one] Squash { $count } commit
       *[other] Squash { $count } commits
    }
commands-cherry-pick-commits =
    { $count ->
        [one] Cherry pick { $count } commit
       *[other] Cherry pick { $count } commits
    }
commands-checkout-branch = Checkout branch
commands-checkout-this-commit-detached-head = Checkout this commit (detached HEAD)
commands-this-commit = this commit
commands-create-worktree-from-2 = Create worktree from
commands-create-annotated-tag-here = Create annotated tag here
commands-copy-commit-message = Copy commit message
commands-copy-link-to-this-commit = Copy link to this commit
commands-create-fixup-commit-for-this-commit = Create fixup commit for this commit
commands-commit-the-currently-staged-changes-as = Commit the currently staged changes as a fixup for “{ $summary }”?
commands-create-fixup = Create Fixup
commands-create-fixup-commit = Create fixup commit
commands-rebase-onto-this-commit = Rebase { $branch } onto this commit
commands-edit-commit-history = Edit commit history
commands-create-patch-from-commit = Create patch from commit
commands-share-a-private-patch = Share a private patch
commands-push-and-start-a-pull-request = Push { $branch } and start a pull request
commands-compare-commit-against-working-directory = Compare commit against working directory
commands-copy-branch-name-2 = Copy branch name: { $name }
commands-pin-to-left-2 = Pin to Left: { $name }
commands-unpin-from-left-2 = Unpin { $name } from Left
commands-solo-2 = Solo: { $name }
commands-select-a-commit-on-the-checked = Select a commit on the checked-out branch
commands-interactive-rebase-children-of =
    { $count ->
        [one] Interactive Rebase { $count } child of { $sha }
       *[other] Interactive Rebase { $count } children of { $sha }
    }
commands-interactive-rebase-from-here = Interactive Rebase { $branch } from here
commands-recompose-commits-with-ai =
    { $count ->
        [one] Recompose { $count } commit from here with AI
       *[other] Recompose { $count } commits from here with AI
    }
commands-squash-into-the-commit-below = Squash into the commit below
commands-drop-commit = Drop commit
commands-move-commit-up = Move commit up
commands-move-commit-down = Move commit down
commands-apply-stash = Apply Stash
commands-create-branch-from-stash-2 = Create branch from stash…
commands-edit-stash-message = Edit stash message
commands-stash-message = Stash message
commands-delete-stash = Delete Stash
commands-delete-this-stash = Delete this stash?
commands-copy-stash-sha = Copy stash sha
commands-apply-stashed-file = Apply stashed file
commands-restore-file-from-this-commit = Restore file from this commit
commands-replace-in-the-working-folder-with = Replace { $file } in the working folder with its version from { $sha }? Its current changes are kept as a backup you can restore from Actions.
commands-restore-this-file = Restore this file?
commands-unstage = Unstage
commands-stage = Stage
commands-stash-file = Stash file
commands-discard-changes = Discard changes
commands-discard-unstaged-changes-to-the-rename = Discard unstaged changes to { $file }? The rename will stay staged. You can undo this.
commands-discard-all-changes-to-you-can = Discard all changes to { $file }? You can undo this.
commands-discard = Discard
commands-discard-changes-2 = Discard changes?
commands-ignore-this-file = Ignore this file
commands-ignore-all-files-in = Ignore all files in "{ $folder }"
commands-ignore-extension-untrack-selected = Ignore new { $extension } files and stop tracking only this file
commands-ignore-all-files-with-extension = Ignore all files with extension { $extension }
commands-ignore = Ignore
commands-ignore-and-stop-tracking = Ignore and stop tracking
commands-track-files-with-git-lfs = Track { $extension } files with Git LFS
commands-create-patch-from-file-changes = Create patch from file changes
commands-delete-file = Delete file
commands-delete-file-2 = Delete File
commands-delete-this-file = Delete this file?
commands-permanently-delete-from-the-working-directory = Permanently delete { $file } from the working directory? Unstaged or untracked contents will be lost. Staged changes are kept.
commands-lock-file = Lock file
commands-unlock-file = Unlock file
commands-track-this-extension-and-require-a = Track this extension and require a lock
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Open in External Diff Tool
commands-open-in-external-merge-tool = Open in External Merge Tool
commands-copy-file-path = Copy file path
commands-stage-files =
    { $count ->
        [one] Stage { $count } file
       *[other] Stage { $count } files
    }
commands-unstage-files =
    { $count ->
        [one] Unstage { $count } file
       *[other] Unstage { $count } files
    }
commands-stash-files =
    { $count ->
        [one] Stash { $count } file
       *[other] Stash { $count } files
    }
commands-discard-changes-to-files =
    { $count ->
        [one] Discard changes to { $count } file
       *[other] Discard changes to { $count } files
    }
commands-discard-all-changes-to-files =
    { $count ->
        [one] Discard all changes to { $count } file? You can undo this.
       *[other] Discard all changes to { $count } files? You can undo this.
    }
commands-delete-files =
    { $count ->
        [one] Delete { $count } file
       *[other] Delete { $count } files
    }
commands-delete-these-files = Delete these files?
commands-permanently-delete-files =
    { $count ->
        [one] Permanently delete { $count } file from the working directory?
       *[other] Permanently delete { $count } files from the working directory?
    }
commands-delete-files-2 = Delete Files
commands-copy-file-paths = Copy file paths
commands-copy-file-contents-to-clipboard = Copy file contents to clipboard
commands-open-in = Open in { $editor }
commands-open-file-in-default-program = Open file in default program
commands-file-history-2 = File History
commands-containing-folder-history = Containing folder history

## keys.rs

commands-repo-actions = Repo Actions
commands-navigation = Navigation
commands-command-palette = Command Palette
commands-ui = UI
commands-fetch-all = Fetch All
commands-pull = Pull
commands-push = Push
commands-create-branch = Create Branch
commands-checkout = Checkout
commands-switch-branch = switch branch
commands-branch-actions = Branch Actions
commands-merge-rebase-fast-forward-compare-branches = merge rebase fast forward compare branches drag drop
commands-create-tag = Create Tag
commands-stash = Stash
commands-stash-and-keep-staged-changes = Stash and Keep Staged Changes
commands-stash-untracked-files-only = Stash Untracked Files Only
commands-pop-stash = Pop Stash
commands-stage-all-changes = Stage all changes
commands-unstage-all-changes = Unstage all changes
commands-discard-all-changes = Discard all changes
commands-reset-hard-all = reset hard all
commands-undo = Undo
commands-redo = Redo
commands-focus-commit-message = Focus commit message
commands-view-working-directory-changes-wip = view working directory changes wip
commands-search-commits = Search Commits
commands-review-commit-ai-context = Review Commit AI Context
commands-file-history = file history
commands-history = History
commands-blame = Blame
commands-open-repo-in-vs-code = Open Repo in VS Code
commands-command-line-console = command line console
commands-open-external-terminal = Open External Terminal
commands-folder-explorer-finder = folder explorer finder
commands-open-in-file-manager = Open in File Manager
commands-open-in-external-diff-merge-tool = Open in External Diff/Merge Tool
commands-configure-gitflow = Configure Gitflow
commands-configure-lfs = configure lfs
commands-initialize-lfs-on-this-repo = Initialize LFS on this repo
commands-prune-lfs-storage = prune lfs storage
commands-review-git-lfs-cache-cleanup = Review Git LFS Cache Cleanup
commands-configure-commit-signing = Configure Commit Signing
commands-gpg-ssh-accounts-identity = gpg ssh accounts identity
commands-add-remote = Add Remote
commands-set-upstream = Set Upstream
commands-add-a-new-worktree = Add a new worktree
commands-add-submodule = Add Submodule
commands-compare-commit-ranges = Compare commit ranges
commands-repository-maintenance = Repository maintenance
commands-go-to-head = Go to HEAD
commands-go-to-line = Go to Line
commands-next-change = Next Change
commands-previous-change = Previous Change
commands-fetch-more-repository-history = Fetch more repository history
commands-recover-commits-from-reflog = Recover commits from reflog
commands-clean-up-local-branches = Clean Up Local Branches
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello connect
commands-integrations = Integrations
commands-sparse-checkout = Sparse Checkout
commands-new-tab = New Tab
commands-close-tab = Close Tab
commands-reopen-closed-tab = Reopen Closed Tab
commands-open-tabs-list = Open Tabs List
commands-jump-to-the-next-open-tab = Jump to the next open tab
commands-jump-to-the-previous-open-tab = Jump to the previous open tab
commands-move-tab-left = Move Tab Left
commands-reorder-rearrange = reorder rearrange
commands-move-tab-right = Move Tab Right
commands-select-tab-1 = Select Tab 1
commands-select-tab-2 = Select Tab 2
commands-select-tab-3 = Select Tab 3
commands-select-tab-4 = Select Tab 4
commands-select-tab-5 = Select Tab 5
commands-select-tab-6 = Select Tab 6
commands-select-tab-7 = Select Tab 7
commands-select-tab-8 = Select Tab 8
commands-select-tab-9 = Select Tab 9
commands-open-repo = Open Repo
commands-search-for-a-repository-to-open = Search for a repository to open
commands-clone-repo = Clone Repo
commands-init-repo = Init Repo
commands-initialize-create = initialize create
commands-open-workspaces = Open Workspaces
commands-manage-workspaces = Manage Workspaces
commands-workspace-group-repositories-create-delete-expor = workspace group repositories create delete export
commands-open-repo-management = Open Repo Management
commands-repositories-favorites-recent-fetch-all-pull = repositories favorites recent fetch all pull all
commands-open-favorite-repo-1 = Open Favorite Repo 1
commands-open-favorite-repo-2 = Open Favorite Repo 2
commands-open-favorite-repo-3 = Open Favorite Repo 3
commands-open-favorite-repo-4 = Open Favorite Repo 4
commands-open-favorite-repo-5 = Open Favorite Repo 5
commands-open-favorite-repo-6 = Open Favorite Repo 6
commands-open-favorite-repo-7 = Open Favorite Repo 7
commands-open-favorite-repo-8 = Open Favorite Repo 8
commands-open-favorite-repo-9 = Open Favorite Repo 9
commands-toggle-command-palette = Toggle Command Palette
commands-toggle-left-panel = Toggle Left Panel
commands-toggle-commit-details-panel = Toggle Commit Details Panel
commands-in-app-terminal-command-line-console = in-app terminal command line console
commands-toggle-terminal-panel = Toggle Terminal Panel
commands-new-terminal-tab = New Terminal Tab
commands-close-terminal-tab = Close Terminal Tab
commands-next-terminal-tab = Next Terminal Tab
commands-previous-terminal-tab = Previous Terminal Tab
commands-select-terminal-tab-1 = Select Terminal Tab 1
commands-select-terminal-tab-2 = Select Terminal Tab 2
commands-select-terminal-tab-3 = Select Terminal Tab 3
commands-select-terminal-tab-4 = Select Terminal Tab 4
commands-select-terminal-tab-5 = Select Terminal Tab 5
commands-select-terminal-tab-6 = Select Terminal Tab 6
commands-select-terminal-tab-7 = Select Terminal Tab 7
commands-select-terminal-tab-8 = Select Terminal Tab 8
commands-select-terminal-tab-9 = Select Terminal Tab 9
commands-increase-zoom = Increase Zoom
commands-decrease-zoom = Decrease Zoom
commands-reset-zoom = Reset Zoom
commands-toggle-toolbar-labels = Toggle Toolbar Labels
commands-toggle-menus-in-title-bar = Toggle Menus in Title Bar
commands-switch-theme = Switch Theme
commands-switch-to-profile = Switch to Profile
commands-keyboard-shortcuts = Keyboard Shortcuts
commands-preferences-options = preferences options
commands-settings = Settings
commands-activity-log = Activity Log
commands-logs = logs
commands-filter-the-left-panel = Filter the left panel
commands-toggle-full-screen = Toggle Full Screen
commands-global = Global
commands-repository = Repository
commands-terminal = Terminal
commands-open-a-repository-first = Open a repository first
commands-open-a-files-changes-first = Open a file's changes first
commands-external-comparison-of-saved-commits-ranges = External comparison of saved commits, ranges and stashes is not available. Use the in-app diff for this selection.
commands-there-is-no-favorite-repository = There is no favorite repository { $number }.
commands-editor-ide = { $group } editor ide
commands-open-repo-in = Open Repo in { $name }
commands-local-branch = local branch
commands-remote-branch = remote branch
commands-tag = tag
commands-current-choice = current
commands-workspace = Workspace
commands-workspace-repositories =
    { $count ->
        [one] { $count } repository
       *[other] { $count } repositories
    }
commands-local = Local
commands-remote = Remote
commands-branches = Branches
commands-tags = Tags
commands-files = Files
commands-search-for-commands-and-actions-e = Search for commands and actions (e.g., Open Repo)
commands-search-for-a-branch-to-checkout = Search for a branch to checkout
commands-choose-the-source-branch = Choose the source branch
commands-choose-the-target-branch-or-tag = Choose the target branch or tag
commands-search-for-a-file-to-view = Search for a file to view its history / blame
commands-search-for-a-file-to-view-2 = Search for a file to view who did what (i.e. its blame)
commands-search-for-a-theme-to-switch = Search for a theme to switch to
commands-search-for-a-profile-to-switch = Search for a profile to switch to
commands-search-for-a-workspace-to-open = Search for a workspace to open
commands-loading-files = Loading files…
commands-no-matches = No matches
commands-filter-shortcuts-f = Filter shortcuts ({ $menu } + F)
commands-preview-default-for = Preview default for { $command }
commands-reset = Reset
commands-press-keys = Press keys…
commands-click-then-press-the-new-keys = Click, then press the new keys (Esc cancels, Backspace removes)
commands-same-scope-conflict = Same-scope conflict
commands-context-overlap = Context overlap
commands-available-throughout-gitcraft-including-its-text = Available throughout GitCraft, including its text fields.
commands-available-throughout-gitcraft-when-a-text = Available throughout GitCraft when a text field does not have focus.
commands-requires-an-open-repository-editor-shortcuts = Requires an open repository. Editor shortcuts take priority when their panel handles the key.
commands-controls-the-built-in-terminal-for = Controls the built-in terminal for the active repository.
commands-also-assigned-to =
    { $scope }
    { $hint }

    Also assigned to
    { $others }
commands-no-shortcut = No shortcut
commands-default = Default · { $shortcut }
commands-restore-default = Restore Default
commands-cancel = Cancel
commands-default-also-assigned-to = Default also assigned to { $overlaps }
commands-built-in = Built-in
commands-select-a-graph-row = Select a graph row
commands-stage-or-unstage-the-file-in = Stage or unstage the file in the diff
commands-save-file-edits = Save file edits
commands-custom-shortcuts-need-ctrl-alt-or = Custom shortcuts need Ctrl, Alt, or the platform modifier (or an F key).
# Keys in the keyboard shortcuts list; translate only "or".
commands-arrow-keys-or-j-k = ↑ / ↓ or J / K
# The Home and End keys, named as the keyboard labels them.
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Select the first or last loaded graph row
commands-clear-the-graph-selection-or-close = Clear the graph selection or close the active view
commands-commit-from-the-summary-or-description = Commit from the summary or description

commands-discard-review-details =
    { $prompt }

    { $items }
commands-discard-inverse-preview =
    Changes that will be applied to { $file } (+ restores a line, - removes a line)

    { $changes }
commands-discard-preview-limited = Preview shortened. The action includes the full selection.
commands-select-the-line-in-the-file-editor = Select the line in the file editor, then the next
commands-insert-a-line-below-or-above-in-the = Insert a line below or above in the file editor
commands-indent-or-outdent-lines-in-the-file = Indent or outdent lines in the file editor
commands-expand-or-shrink-the-selection-in-the = Expand or shrink the selection in the file editor
commands-discard-inverse-with-mode =
    Discarding these lines in { $file } also reverses the following file mode change.
    { $mode }

    Lines to restore (+) or remove (-)
    { $changes }
