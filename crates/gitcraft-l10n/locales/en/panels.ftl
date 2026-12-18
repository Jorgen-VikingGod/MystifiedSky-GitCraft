# The left panel (branches, remotes, tags, stashes …) and the details panel (commits, working changes, commit message).
#
# English is the source text. See docs/TRANSLATING.md before changing a message:
# a changed meaning needs a new id, so translations of the old text are not kept.


## conflict.rs

# A heading over the AI's notes on a merge conflict, with how many there are.
panels-ai-notes = AI notes ({ $count })

## left.rs

panels-local-branches = Local branches
panels-remotes = Remotes
panels-worktrees = Worktrees
panels-stashes = Stashes
panels-patches = Patches
panels-pull-requests = Pull requests
panels-issues = Issues
panels-teams-and-conflict-prevention = Teams and conflict prevention
panels-tags = Tags
panels-submodules = Submodules
panels-sidebar-sections = Sidebar sections
panels-choose-which-sections-appear-and-set = Choose which sections appear and set their order. Active warnings can bring back a section.
panels-move-section =
    { $direction ->
        [up] Move { $section } up
       *[down] Move { $section } down
    }
panels-reset-to-default = Reset to Default
panels-done = Done
panels-collapse-panel-ctrl-j = Collapse Panel (Ctrl+J)
panels-agents = Agents
panels-list = List
panels-loading = Loading…
panels-viewing = Viewing
panels-customize-sidebar-sections = Customize sidebar sections
panels-filter-ctrl-alt-f = Filter (Ctrl + Alt + f)
panels-clean-up-local-branches = Clean up local branches
# A section heading in the left panel.
panels-local-heading = LOCAL
panels-add-a-remote = Add a remote
# A section heading in the left panel.
panels-remote-heading = REMOTE
panels-fetch = Fetch { $remote }
panels-remote-details-for = Remote details for { $remote }
panels-open-remote = Open Remote: { $remote }
panels-hide-all-remote-branches = Hide all { $remote } branches
panels-show-all-remote-branches = Show all { $remote } branches
panels-remove = Remove { $remote }
panels-add-a-new-worktree = Add a new worktree
# A section heading in the left panel.
panels-worktrees-heading = WORKTREES
panels-main-worktree = main worktree
panels-open-worktree = Open worktree
panels-lock-worktree = Lock worktree
panels-unlock-worktree = Unlock worktree
panels-remove-worktree = Remove worktree
panels-remove-worktree-and-delete-branch = Remove worktree and delete branch…
panels-gitflow-settings = Gitflow settings
panels-start-feature = Start Feature
panels-start-hotfix = Start Hotfix
panels-start-release = Start Release
panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Right-click to finish this feature
        [release] Right-click to finish this release
       *[hotfix] Right-click to finish this hotfix
    }
panels-finish = Finish { $branch }
panels-stop-tracking = Stop tracking { $pattern }
panels-another-user = Another user
panels-you = You
panels-locked-by = Locked by { $owner }
panels-unlock = Unlock { $file }
panels-force-unlock = Force unlock
panels-force-unlock-2 = Force Unlock
panels-force-unlock-this-file = Force unlock this file?
panels-remove-the-git-lfs-lock-on = Remove the Git LFS lock on { $file }?
panels-could-not-verify-git-lfs-locks = Could not verify Git LFS locks.
panels-no-patterns-tracked-yet-right-click = No patterns tracked yet. Right-click a file to track its type with LFS.
# A section heading in the left panel.
panels-stashes-heading = STASHES
# A section heading in the left panel.
panels-patches-heading = PATCHES
panels-save-uncommitted-changes-as-a-patch = Save uncommitted changes as a patch…
panels-apply-a-patch-file = Apply a patch file…
panels-share-a-private-patch = Share a private patch…
# A section heading in the left panel.
panels-teams-heading = TEAMS
panels-checking-for-conflicts = Checking for conflicts…
panels-conflict-prevention-is-off-for-this = Conflict prevention is off for this repository.
panels-merge-target = Merge target  { $target }
panels-last-checked = Last checked  { $time }
panels-no-conflicts-in-the-committed-changes = No conflicts in the committed changes.
panels-potential-conflicts-in-committed-changes-pick = Potential conflicts in committed changes. Pick a file to compare both tips.
panels-compare = Compare
panels-compare-with = Compare { $file } with { $target }
panels-compare-2 = Compare { $file }
# A section heading in the left panel.
panels-tag-target-tree = Tree
panels-tag-target-file = File
panels-tag-target-unknown = Unavailable
panels-tags-heading = TAGS
panels-add-submodule = Add Submodule
# A section heading in the left panel.
panels-submodules-heading = SUBMODULES
panels-this-submodule-is-in-sync-with = This submodule is in-sync with your repository.
panels-this-submodule-is-out-of-sync = This submodule is out-of-sync with your repository.
panels-your-submodule-directory-has-not-been = Your submodule directory has not been initialized.
panels-this-submodule-has-a-conflict = This submodule has a conflict.
panels-inspect-submodule = Inspect submodule
panels-open-submodule = Open submodule: { $path }
panels-initialize = Initialize { $path }
panels-update = Update { $path }
panels-delete-this-submodule = Delete this submodule
panels-remove-2 = Remove
panels-remove-local-changes-must-be-committed = Remove { $path }? Local changes must be committed, stashed, or backed up first.
panels-remove-this-submodule = Remove this submodule?
panels-upstream-gone = upstream gone
panels-hide-in-the-graph = Hide in the graph
panels-show-in-the-graph = Show in the graph
panels-the-upstream-branch-no-longer-exists = The upstream branch { $upstream } no longer exists locally. Fetch with pruning or set a new upstream.
panels-checked-out = Checked out
panels-double-click-to-open-its-worktree = Double-click to open its worktree
panels-double-click-to-check-out-and = Double-click to check out and fast-forward the local branch if it's behind
panels-double-click-to-checkout = Double-click to checkout
panels-hide-all =
    { $what ->
        [local] Hide all local branches
        [remote] Hide all remotes
       *[tag] Hide all tags
    }
panels-show-all =
    { $what ->
        [local] Show all local branches
        [remote] Show all remotes
       *[tag] Show all tags
    }
panels-local = Local
panels-remote = Remote
panels-pull-requests-2 = Pull Requests
panels-teams = Teams
panels-expand-panel-ctrl-j = Expand Panel (Ctrl+J)
panels-focus-section = Focus { $section } section
panels-restore-sidebar-sections = Restore sidebar sections

## right.rs

panels-no-matching-files = No matching files.
panels-this-folder-is-empty = This folder is empty.
panels-loading-files = Loading files…
panels-all-changes = All changes
panels-tracked-changes-only = Tracked changes only
panels-keep-staged-changes = Keep staged changes
panels-untracked-files-only = Untracked files only
panels-include-staged-unstaged-and-untracked-files = Include staged, unstaged, and untracked files.
panels-new-untracked-files-stay-in-the = New untracked files stay in the working folder.
panels-stash-changes-and-new-files-while = Stash changes and new files while keeping staged changes in place.
panels-leave-tracked-edits-and-the-index = Leave tracked edits and the index in place.
panels-a-file-with-staged-and-unstaged =
    { "" }
    A file with staged and unstaged changes appears in both counts.
# $overlap is empty or the note about files counted twice, on a line of its own.
panels-discard-summary =
    { $count ->
        [one] { $count } file affected
       *[other] { $count } files affected
    }

    Staged  { $staged }
    Unstaged  { $unstaged }
    Untracked  { $untracked }{ $overlap }

    Use Undo or the discard backup in Actions to recover the files.
panels-resolve-the-files-to-keep-the = Resolve the files to keep the reapplied changes.
panels-stash-pop-stopped-on-conflicts = Stash pop stopped on conflicts
panels-stash-apply-stopped-on-conflicts = Stash apply stopped on conflicts
panels-resolve-the-files-on-the-new = Resolve the files on the new branch.
panels-stash-branch-stopped-on-conflicts = Stash branch stopped on conflicts
panels-pull-completed-with-autostash-conflicts = Pull completed with autostash conflicts
panels-the-upstream-changes-are-on-the = The upstream changes are on the branch. Resolve the local changes that Git reapplied.
panels-other-conflicts-remain = Other conflicts remain
panels-stash-conflicts-resolved = Stash conflicts resolved
# While recovering from a conflict, how many of the paths are in each state. $scope is stash or conflict.
panels-recovery-summary =
    { $scope ->
        [stash] Stash paths · { $unresolved } unresolved · { $staged } staged · { $unstaged } unstaged
       *[conflict] Conflict paths · { $unresolved } unresolved · { $staged } staged · { $unstaged } unstaged
    }
panels-retained-stash = Retained stash · { $sha } · { $message }
panels-check-stashes-for-the-copy-git = Check Stashes for the copy Git saved after the conflict.
panels-the-original-stash-is-absent-from = The original stash is absent from the current stash list.
panels-review-resolved-stash-paths =
    { $count ->
        [one] Review { $count } resolved path and any other reapplied changes before committing or deleting the stash.
       *[other] Review { $count } resolved paths and any other reapplied changes before committing or deleting the stash.
    }
panels-review-stash = Review Stash
panels-dismiss = Dismiss
panels-partially-staged = Partially staged
panels-partially-staged-2 = { $path } (partially staged)
panels-partially-staged-this-file-has-staged =
    { "" }
    Partially staged · This file has staged and unstaged changes.
panels-collapse-all = Collapse All
panels-expand-all = Expand All
panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } file change in working directory
       *[other] { $count } file changes in working directory
    }
panels-view-changes = View Changes
panels-back-to-history = Back to History
panels-move-to-bottom = Move to bottom
panels-move-to-right = Move to right
panels-recompose-with-ai = Recompose with AI
panels-sorted-by-path-click-to-sort = Sorted by path (click to sort by status)
panels-sorted-by-status-click-to-sort = Sorted by status (click to sort by path)
panels-path = Path
panels-tree = Tree
panels-resolve-the-conflicts-or-abort-the = Resolve the conflicts or abort the operation before discarding changes.
panels-checking-discard = Checking the changes to discard…
panels-review-discard = Review discard
panels-discard-all = Discard All
panels-discard-all-changes = Discard all changes?
panels-cannot-preview-discard = Cannot preview discard
panels-check-again = Check Again
panels-close = Close
panels-pulled-branch = Pulled branch
panels-stashed-local-changes = Stashed local changes
panels-current-changes = Current changes
panels-stashed-changes = Stashed changes
panels-discard-all-changes-2 = Discard all changes
# The branch name is drawn right after this text.
panels-file-changes-on-branch =
    { $count ->
        [one] { $count } file change on
       *[other] { $count } file changes on
    }
panels-compose-commits-with-ai = Compose commits with AI
panels-conflicts-in-progress = Conflicts in progress
panels-file-conflicts-were-found =
    { $count ->
        [one] A file conflict was found
       *[other] { $count } file conflicts were found
    }
panels-conflicted-files = Conflicted Files ({ $count })
panels-mark-all-resolved = Mark All Resolved
panels-current = Current
panels-incoming = Incoming
panels-take-current = Take current ({ $branch })
panels-take-incoming = Take incoming ({ $branch })
panels-open-in-the-merge-tool = Open in the merge tool
panels-mark-resolved = Mark resolved
panels-filter-changed-files = Filter changed files
panels-clear = Clear
# A file list heading while a filter hides some files.
panels-files-shown-of-total = { $label } ({ $shown } of { $total })
panels-unstaged-files = Unstaged Files
panels-stage-all-including-hidden = Stage all changes, including files hidden by the filter
panels-stage-all = Stage All
panels-stage-all-changes = Stage All Changes
panels-no-unstaged-changes = No unstaged changes
panels-no-unstaged-files-match-the-filter = No unstaged files match the filter
panels-working-directory-clean = Working directory clean
panels-stage-file = Stage File
panels-staged-files = Staged Files
panels-unstage-all-including-hidden = Unstage all changes, including files hidden by the filter
panels-unstage-all = Unstage All
panels-unstage-all-changes = Unstage All Changes
panels-unstage-file = Unstage File
panels-no-staged-files-match-the-filter = No staged files match the filter
panels-commit = Commit
panels-patch = Patch
panels-stash = Stash
# A check box above the commit message box. The commit button then reads Amend Previous Commit.
panels-amend-previous-commit-option = Amend previous commit
panels-generate-a-commit-message-with-ai = Generate a commit message with AI
panels-review-ai-context = Review AI Context…
panels-could-not-generate-a-commit-message = Could not generate a commit message. { $error }
panels-copy-error = Copy error
panels-ai-settings = AI Settings
panels-share-your-uncommitted-changes-as-a = Share your uncommitted changes as a .patch file, without pushing a branch. Untracked files must be staged first. Anyone can apply it with GitCraft or git apply.
panels-stash-title = Stash title
panels-name-the-stash-with-ai = Name the stash with AI
panels-commit-options = Commit options
panels-compose-with-ai = Compose with AI
panels-split-your-changes-into-focused-commits = Split your changes into focused commits with AI
panels-explain-the-working-changes-with-ai = Explain the working changes with AI
panels-unavailable = Unavailable
panels-git-default-key = Git default key
panels-off = Off
panels-author = Author · { $author }
panels-this-amend-keeps-as-the-author = This amend keeps { $author } as the author.
panels-signing = Signing · { $signing }
panels-effective-git-signing-configuration-for-this =
    Effective Git signing configuration for this worktree
    { $signing }
panels-reading-git-identity = Reading Git identity…
panels-push-after-committing = Push after committing
panels-invalid-coauthors = Enter each co-author as Name <email> and separate people with commas. Put names containing commas in double quotes.
panels-co-authors = Co-authors:
panels-adds-a-co-authored-by-line = Adds a Co-authored-by line for each person (separate several with commas)
panels-name-email = Name <email>, …
panels-skip-git-hooks = Skip Git hooks
panels-add-a-signed-off-by-trailer = Add a Signed-off-by trailer using your Git identity
panels-sign-off-dco = Sign off (DCO)
panels-amend-message-only = Amend message only
panels-staged-unstaged-stay = { $staged } staged · { $unstaged } unstaged stay
panels-commit-includes-the-staged-changes-unstaged = Commit includes the staged changes. Unstaged edits and untracked files stay in the working folder.
panels-scope = Scope
panels-waiting-for-git = Waiting for Git
panels-no-tracked-changes-for-a-patch = No Tracked Changes for a Patch
panels-save-patch = Save Patch
panels-no-changes-in-this-scope = No Changes in This Scope
panels-stash-changes-to-files =
    { $count ->
        [one] Stash Changes to { $count } File
       *[other] Stash Changes to { $count } Files
    }
panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Resolve { $count } Conflict to Commit
       *[other] Resolve { $count } Conflicts to Commit
    }
panels-commit-and-merge = Commit and Merge
panels-no-changes-to-commit = No Changes to Commit
panels-stage-files-to-commit = Stage Files to Commit
panels-type-a-message-to-commit = Type a Message to Commit
panels-amend-previous-commit = Amend Previous Commit
panels-amend-previous-commit-and-push = Amend Previous Commit and Push
panels-commit-changes-to-files =
    { $count ->
        [one] Commit Changes to { $count } File
       *[other] Commit Changes to { $count } Files
    }
panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Commit Changes to { $count } File and Push
       *[other] Commit Changes to { $count } Files and Push
    }
panels-wait-for-the-running-commit-to = Wait for the running commit to finish before committing again.
panels-resolve-and-stage-every-conflicted-file = Resolve and stage every conflicted file before committing.
panels-amend-a-published-commit = Amend a published commit?
panels-this-commit-is-already-on-its = This commit is already on its upstream branch. Amending it changes its ID and may require a force push.
panels-amend-commit = Amend commit
panels-filter-visible-files = Filter visible files
panels-retry-folder-load = Retry folder load
panels-submodule-at = Submodule at { $commit }
panels-this-path-contains-bytes-outside-utf = This path contains bytes outside UTF-8 and cannot be opened.
panels-loading-commit = Loading commit…
# At the top of the commit details, before the short commit SHA.
panels-commit-label = commit:
panels-copy-commit-sha = Copy commit sha
panels-close-esc = Close (Esc)
panels-explain-this-commit-with-ai = Explain this commit with AI
panels-verified-signature = Verified signature
panels-bad-signature = Bad signature
panels-valid-signature-unknown-trust = Valid signature, unknown trust
panels-expired-signature = Expired signature
panels-signature-key-expired = Signature key expired
panels-signature-key-revoked = Signature key revoked
panels-signature-could-not-be-checked = Signature could not be checked
# In the commit details, when the commit was written. $date is a formatted date and time.
panels-authored-date = authored { $date }
panels-based-on = Based on
panels-parent = Parent
# A menu with the other parents of a merge commit.
panels-more-parents = +{ $count } more
panels-compare-with-2 = Compare with
panels-parent-2 = Parent { $number } · { $sha }
panels-delete-reviewed-stash = Delete Reviewed Stash
panels-delete-the-saved-copy-after-reviewing = Delete the saved copy after reviewing its files
panels-resolve-the-conflicts-first = Resolve the conflicts first
# How many files a commit modified.
panels-modified-count = { $count } modified
# How many files a commit added.
panels-added-count = + { $count } added
# How many files a commit deleted.
panels-deleted-count = − { $count } deleted
panels-files = Files
panels-include-unchanged-files = Include unchanged files
panels-browse-every-file-in-this-commit = Browse every file in this commit, including files it did not change
panels-loading-files-2 = Loading files...
panels-no-file-changes-to-show = No file changes to show.
panels-the-stash-or-conflict-state-changed = The stash or conflict state changed. Review it again before deleting.
panels-delete-the-saved-stash-after-reviewing = Delete the saved stash { $sha } ({ $message }) after reviewing the reapplied files?
panels-delete-reviewed-stash-2 = Delete reviewed stash?
panels-delete-stash = Delete Stash
panels-resolve-the-current-conflicts-before-deleting = Resolve the current conflicts before deleting the saved stash.
panels-compare-with-upstream = Compare with upstream
panels-viewing-diff-between-a-commit-and = Viewing diff between a commit and the WIP
panels-combined-changes = Combined changes
panels-viewing-diff-between-2-commits = Viewing diff between 2 commits
panels-close-comparison-esc = Close comparison (Esc)
panels-from = From
panels-to = To
panels-working-directory = Working directory
panels-copy = Copy { $sha }
panels-the-upstream-is-a-local-branch = The upstream is a local branch.
panels-comparison-uses-a-snapshot-of-fetch = Comparison uses a snapshot of { $remote }. Fetch status when it was requested: { $status }
panels-swap-endpoints = Swap endpoints
# How many files differ between two compared commits.
panels-files-changed =
    { $count ->
        [one] { $count } file changed
       *[other] { $count } files changed
    }
panels-clear-selection-esc = Clear selection (Esc)
panels-selected-commit-actions = Selected commit actions
panels-interactive-rebase = Interactive Rebase
panels-drop-commits =
    { $count ->
        [one] Drop { $count } commit
       *[other] Drop { $count } commits
    }
panels-commits-selected =
    { $count ->
        [one] { $count } commit selected
       *[other] { $count } commits selected
    }
panels-select-consecutive-commits-to-see-their = Select consecutive commits to see their combined changes.

## spelling.rs

panels-commit-summary = Commit summary
panels-description = Description
panels-no-spelling-suggestions = No spelling suggestions
panels-review-changes = Review changes
panels-checking-work = Checking the current branch and files…
