# Messages from hosting services and accounts (the back end).
#
# English is the source text. See docs/TRANSLATING.md before changing a message:
# a changed meaning needs a new id, so translations of the old text are not kept.


## accounts.rs

core-hosting-use-letters-numbers-hyphens-or-underscores = Use letters, numbers, hyphens or underscores in the SSH key name.
core-hosting-an-ssh-passphrase-cannot-contain-line = An SSH passphrase cannot contain line breaks or NUL characters.
core-hosting-already-exists = { $file } already exists
core-hosting-could-not-generate-the-ssh-key = Could not generate the SSH key. { $message }
core-hosting-the-ssh-key-was-created-start = The SSH key was created. Start your SSH agent to add it. { $error }
core-hosting-choose-an-ssh-public-key-file = Choose an SSH public key file (.pub).

## avatars.rs

core-hosting-avatar-response = The avatar service returned { $status }.
core-hosting-the-picture-is-too-large = The picture is too large.

## hosting.rs

# Where hosting accounts are connected. Use the translated Preferences window title and Integrations section name.
core-hosting-settings = Preferences > Integrations
core-hosting-unlock-your-login-keychain-and-allow = Unlock your login keychain and allow GitCraft to access it.
core-hosting-check-access-to-windows-credential-manager = Check access to Windows Credential Manager and sign in to your Windows session.
core-hosting-start-and-unlock-a-secret-service = Start and unlock a Secret Service keyring in your desktop session.
core-hosting-gitcraft-could-not-access-the-system = GitCraft could not access the system credential store. { $advice } ({ $error })
core-hosting-unknown-integration = Unknown integration
core-hosting-this-service = this service
core-hosting-enter-the-public-https-url-of = Enter the public HTTPS URL of your Forgejo instance.
core-hosting-forgejo-did-not-accept-the-token = Forgejo did not accept the token. Generate a personal access token under Settings > Applications on this instance.
core-hosting-the-address-did-not-return-a = The address did not return a Forgejo account. Check the instance URL, including its proxy path.
core-hosting-connect-first-preferences-integrations = Connect { $service } first ({ core-hosting-settings }).
core-hosting-the-integration-sign-in-was-refreshed = The integration sign-in was refreshed. Try the action again.
core-hosting-invalid-service-url = Invalid service URL
core-hosting-invalid-http-method = Invalid HTTP method
core-hosting-http-scheduler-closed = HTTP scheduler closed
core-hosting-the-hosting-service-redirected-this-authenticate = The hosting service redirected this authenticated request. Update its configured address; credentials were not forwarded.
core-hosting-the-service-did-not-accept-the = The service did not accept the credentials. Reconnect in { core-hosting-settings }.
core-hosting-could-not-read-the-hosting-response = Could not read the hosting response.
core-hosting-the-hosting-response-exceeded-its-10 = The hosting response exceeded its 10 MB budget; narrow the query.
# Added after an HTTP 403 error from a hosting service: "403: Forbidden - the token may be missing a permission".
core-hosting-the-token-may-be-missing-a = the token may be missing a permission
core-hosting-the-request-timed-out = The request timed out.
core-hosting-the-request-contains-an-invalid-address = The request contains an invalid address or header.
core-hosting-tls-verification-failed-check-the-server = TLS verification failed. Check the server certificate and the system trust store.
core-hosting-dns-lookup-failed-check-the-server = DNS lookup failed. Check the server hostname.
core-hosting-the-proxy-connection-failed-check-the = The proxy connection failed. Check the system proxy settings.
core-hosting-the-server-connection-failed-check-the = The server connection failed. Check the address and connection.
core-hosting-the-server-response-could-not-be = The server response could not be read.
core-hosting-the-service-is-rate-limited-until = The service is rate limited until { $time }. Try again then.
core-hosting-token-accepted = token accepted
core-hosting-git-credential-manager-timed-out = Git Credential Manager timed out.
core-hosting-does-not-support-browser-sign-in = { $service } does not support browser sign-in. Use a personal access token.
core-hosting-git-credential-manager-is-unavailable-install = Git Credential Manager is unavailable. Install it for your platform or paste an access token.
core-hosting-the-sign-in-was-cancelled = The sign-in was cancelled.
core-hosting-the-github-cli-gh-isnt-installed = The GitHub CLI (gh) isn't installed.
core-hosting-the-github-cli-isnt-signed-in = The GitHub CLI isn't signed in (run `gh auth login`).
core-hosting-specify-a-connected-gitea-forgejo-or = Specify a connected Gitea, Forgejo or Codeberg service.
core-hosting-choose-a-server-remote-for-this = Choose a server remote for this branch before starting a pull request.
core-hosting-the-upstream-must-point-to-a = The upstream must point to a branch.
core-hosting-the-push-remote-is-not-a = The push remote is not a supported hosting service.

## hosting_api.rs

core-hosting-the-repository-service-returned-a-url = The repository service returned a URL outside the configured Forgejo API path.
core-hosting-enter-a-github-repository-as-owner = Enter a GitHub repository as owner/repository.
core-hosting-enter-the-name-of-an-existing = Enter the name of an existing destination branch.
core-hosting-enter-a-patch-filename-ending-in = Enter a patch filename ending in .patch. Use letters, numbers, dots, hyphens or underscores.
core-hosting-choose-an-active-github-repository-with = Choose an active GitHub repository with private visibility.
core-hosting-github-did-not-confirm-the-signed = GitHub did not confirm the signed-in account.
core-hosting-github-did-not-confirm-the-signed-2 = GitHub did not confirm the signed-in account name.
core-hosting-github-did-not-confirm-the-repository = GitHub did not confirm the repository identity.
core-hosting-choose-a-private-repository-that-you = Choose a private repository that you own or administer and can write to.
core-hosting-github-did-not-confirm-the-destination = GitHub did not confirm the destination branch.
core-hosting-a-file-with-that-name-already = A file with that name already exists on the destination branch.
core-hosting-the-signed-in-account-repository-or = The signed-in account, repository or branch tip changed. Review the patch again before uploading.
core-hosting-github-accepted-the-request-but-did = GitHub accepted the request but did not return a commit link. Check the destination branch before trying again.
core-hosting-connect-a-named-account-to-filter = Connect a named account to filter by author or reviewer.
core-hosting-choose-a-commit-with-a-full = Choose a commit with a full Git hash.
core-hosting-pipeline = Pipeline #{ $id }
core-hosting-this-hosting-service-does-not-publish = This hosting service does not publish commit checks through GitCraft.
core-hosting-this-hosting-service-does-not-support = This hosting service does not support pull-request checkout.
core-hosting-resolve-merge-conflicts-on-the-hosting = Resolve merge conflicts on the hosting service.
core-hosting-the-hosting-service-is-checking-mergeability = The hosting service is checking mergeability. Refresh to check again.
core-hosting-the-hosting-service-is-waiting-for = The hosting service is waiting for required reviews or checks.
core-hosting-the-hosting-service-reports-that-this = The hosting service reports that this pull request cannot be merged yet.
core-hosting-the-merge-request-needs-approval = The merge request needs approval.
core-hosting-rebase-the-source-branch-before-merging = Rebase the source branch before merging.
core-hosting-the-hosting-service-reports-an-unmet = The hosting service reports an unmet merge requirement. Review it in the browser.
core-hosting-the-hosting-service-reports-a-blocking = The hosting service reports a blocking merge check. Review it in the browser.
core-hosting-this-hosting-service-does-not-support-2 = This hosting service does not support pull requests.
core-hosting-draft-pull-requests-cannot-be-merged = Draft pull requests cannot be merged.
core-hosting-this-pull-request-is-closed = This pull request is closed.
core-hosting-the-pull-request-has-no-available = The pull request has no available source repository or commit. Refresh it or open it in the browser.
core-hosting-the-azure-repository-has-no-project = The Azure repository has no project.
core-hosting-invalid-work-item-continuation = Invalid work-item continuation
core-hosting-the-service-returned-a-repeated-work = The service returned a repeated work-item page.
core-hosting-set-your-azure-devops-organization-or = Set your Azure DevOps organization or collection in { core-hosting-settings }.
core-hosting-choose-an-issue-tracker = Choose an issue tracker
core-hosting-this-repositorys-remote-isnt-on-a = This repository's remote isn't on a connected service.
core-hosting-creating-issues-isnt-available-for-this = Creating issues isn't available for this service.
core-hosting-not-supported-for-this-service = Not supported for this service
core-hosting-this-pull-request-already-has-a = This pull request already has a merge request running.
core-hosting-stopped-waiting-for-the-rebase-the = Stopped waiting for the rebase. The server may still finish the queued rebase; no merge was sent by this operation.
core-hosting-the-server-rebase-is-still-running = The server rebase is still running. Refresh the pull request before merging.
core-hosting-the-merge-request-source-or-target = The merge request source or target changed during rebase. Refresh it before merging.
core-hosting-the-server-could-not-rebase-this = The server could not rebase this merge request: { $error }
core-hosting-the-server-did-not-report-a = The server did not report a completed rebase and source commit. Refresh before merging.
core-hosting-a-custom-squash-message-requires-the = A custom squash message requires the Squash strategy and must fit within 64 KiB.
core-hosting-the-pull-request-source-is-invalid = The pull request source is invalid. Refresh it before merging.
core-hosting-this-service-uses-its-configured-server = This service uses its configured server default merge strategy. Refresh the pull request and select Server default.
core-hosting-the-server-did-not-confirm-the = The server did not confirm the merge.
core-hosting-choose-a-supported-merge-method = Choose a supported merge method.
core-hosting-merge-cancelled-before-it-was-sent = Merge cancelled before it was sent.
core-hosting-the-server-has-not-confirmed-the = The server has not confirmed the merge. Refresh the pull request to see its status.
core-hosting-this-hosting-service-does-not-support-3 = This hosting service does not support pull request reviews through GitCraft.
# A team asked to review a pull request.
core-hosting-team-reviewer = Team { $team }
core-hosting-the-pull-request-must-be-open = The pull request must be open to submit a review.
core-hosting-review-the-selected-line-message-or = Review the selected line, message or reviewer names and try again.
core-hosting-invalid-gitlab-endpoint = Invalid GitLab endpoint.
core-hosting-gitlab-did-not-confirm-the-review = GitLab did not confirm the review update.
core-hosting-the-merge-request-must-be-open = The merge request must be open to submit a review.
core-hosting-the-review-decision-was-saved-the = The review decision was saved. The summary comment could not be posted: { $error }
core-hosting-gitlab-did-not-return-an-available = GitLab did not return an available diff version.
core-hosting-the-file-is-no-longer-in = The file is no longer in the diff.
core-hosting-review-comparison-changed = The repository or pull request comparison changed. Refresh the review before submitting.
core-hosting-the-pull-request-source-changed-after = The pull request source changed after review. Refresh it before merging.
core-hosting-the-hosting-service-has-not-confirmed = The hosting service has not confirmed that this pull request merged.
core-hosting-the-merged-source-is-different-from = The merged source is different from the reviewed commit. Review the branch before deleting it.
core-hosting-the-source-branch-cannot-be-safely = The source branch cannot be safely identified.
core-hosting-the-pull-request-is-no-longer = The pull request is no longer open in the reviewed repository.
core-hosting-choose-a-different-existing-target-branch = Choose a different existing target branch in this repository.
core-hosting-the-source-commit-is-unavailable = The source commit is unavailable.
core-hosting-the-current-base-commit-is-unavailable = The current base commit is unavailable.
core-hosting-the-requested-base-commit-is-unavailable = The requested base commit is unavailable.
core-hosting-this-pull-request-cannot-be-retargeted = This pull request cannot be retargeted here.
core-hosting-the-source-or-a-base-branch = The source or a base branch changed after review. Review the pull request again.
core-hosting-a-connected-service-stopped-unexpectedly-other = A connected service stopped unexpectedly; other results are available.
core-hosting-could-not-load-pipeline-details-for = { $service } could not load pipeline details for some merge requests.
core-hosting-doesnt-host-repositories = { $service } doesn't host repositories.
core-hosting-doesnt-accept-ssh-keys-from-other = { $service } doesn't accept SSH keys from other apps; copy the key and paste it on its page.

## pagination.rs

core-hosting-this-result-cursor-expired-refresh-the = This result cursor expired; refresh the collection.
core-hosting-the-collection-exceeded-its-two-minute = The collection exceeded its two-minute budget; refresh the collection.
core-hosting-too-many-active-result-cursors-refresh = Too many active result cursors; refresh or narrow the collection.
core-hosting-this-provider-needs-a-composite-result = This provider needs a composite result cursor.
core-hosting-the-collection-exceeded-its-two-minute-2 = The collection exceeded its two-minute budget; narrow the query.
core-hosting-the-service-exceeded-1000-result-pages = The service exceeded 1000 result pages; narrow the query.
core-hosting-the-service-repeated-a-pagination-url = The service repeated a pagination URL; results may be incomplete.
core-hosting-the-collection-exceeded-its-64-mb = The collection exceeded its 64 MB budget; narrow the query.
core-hosting-the-service-changed-its-pagination-format = The service changed its pagination format.
core-hosting-the-service-returned-a-pagination-url = The service returned a pagination URL on a different host; credentials were not forwarded.
core-hosting-the-service-repeated-or-exceeded-its = The service repeated or exceeded its result pages.
core-hosting-the-collection-exceeded-its-two-minute-3 = The collection exceeded its two-minute budget; refresh or narrow the query.
core-hosting-the-service-repeated-a-pagination-url-2 = The service repeated a pagination URL.
core-hosting-result-cursors-exceeded-their-memory-budget = Result cursors exceeded their memory budget; refresh or narrow the query.
core-hosting-too-many-active-result-cursors-refresh-2 = Too many active result cursors; refresh a collection after older cursors expire.

## publishing.rs

core-hosting-configure-the-server-or-organization-in = Configure the server or organization in { core-hosting-settings }.
core-hosting-missing-hosting-account = Missing hosting account
# Where to publish a repository: the personal account, listed with organizations.
core-hosting-personal-account = { $name } (personal)
core-hosting-missing-github-account = Missing GitHub account
core-hosting-missing-gitlab-account = Missing GitLab account
core-hosting-choose-a-supported-hosting-service = Choose a supported hosting service.
# A repository visibility choice.
core-hosting-inherited-from-the-project = Inherited from the project
# A repository visibility choice.
core-hosting-private = Private
# A repository visibility choice.
core-hosting-internal = Internal
# A repository visibility choice.
core-hosting-public = Public
core-hosting-repository-names-may-contain-letters-numbers = Repository names may contain letters, numbers, hyphens, underscores and periods.
core-hosting-this-destination-does-not-support-the = This destination does not support the selected repository visibility.
core-hosting-this-destination-does-not-support-repository = This destination does not support repository descriptions.
core-hosting-choose-a-valid-organization = Choose a valid organization.
core-hosting-choose-a-valid-gitlab-group = Choose a valid GitLab group.
core-hosting-the-service-created-the-repository-but = The service created the repository but returned no clone URL. Check your account before trying again.
core-hosting-the-created-repository-returned-an-invalid = The created repository returned an invalid URL. Check your account before trying again.
core-hosting-the-created-repository-returned-an-unexpected = The created repository returned an unexpected URL. Check your account before trying again.
core-hosting-the-created-repository-belongs-to-a = The created repository belongs to a different Azure collection.
core-hosting-the-created-repository-url-is-outside = The created repository URL is outside the configured Forgejo instance. Check Forgejo's public URL setting.
core-hosting-enter-a-valid-remote-name = Enter a valid remote name.
core-hosting-the-checked-out-branch-or-commit = The checked-out branch or commit changed. Close this panel and review the branch before publishing.
core-hosting-the-selected-account-workspace-or-project = The selected account, workspace or project is no longer available.
core-hosting-check-your-account-for-the-repository =
    { $error }
    Check your account for the repository before retrying; a lost response can occur after creation.
# $visibility is public, internal or private.
core-hosting-the-service-created-but-did-not =
    { $visibility ->
        [public] The service created { $url } but did not confirm the requested public visibility. Verify the repository's access before connecting or pushing.
        [internal] The service created { $url } but did not confirm the requested internal visibility. Verify the repository's access before connecting or pushing.
       *[private] The service created { $url } but did not confirm the requested private visibility. Verify the repository's access before connecting or pushing.
    }
core-hosting-that-remote-already-exists-choose-another = That remote already exists. Choose another name or use the URL tab.
core-hosting-the-remote-url-changed-review-it = The remote URL changed. Review it before pushing.
core-hosting-the-branch-was-pushed-but-its = The branch was pushed, but its upstream could not be saved: { $message }
core-hosting-the-hosted-repository-was-created-at = The hosted repository was created at { $url }, but setup did not finish. { $error }
core-hosting-the-local-repository-was-created-publishing = The local repository was created. Publishing did not finish. { $error }
