# Releasing GitCraft

Run **Release** from Actions on `main` and select **preview** or **stable**. Both channels share one version sequence. The workflow uses the base version in `Cargo.toml` (`[workspace.package]`) for the first release or when raising the version floor. Otherwise it increments the patch of the highest published version. For example, if `v0.1.80` is published and a build of `v0.1.81` fails, the next build still uses `v0.1.81`. The workflow updates the version in its checkout and assigns the final version tag to the source commit when it publishes the completed draft.

The workflow reuses the passing **Tests** push run on `main` for the exact release commit. It runs the full test matrix if that result is unavailable, with the macOS test job on the Intel hosted pool. The regular **Tests** workflow runs macOS tests on Apple silicon.

The workflow builds Windows x64 (NSIS and MSI) and ARM64 (NSIS), macOS (a universal app, as a DMG and an update archive), and Linux x64 and ARM64 (AppImage, DEB, and RPM). Parallel jobs on Intel macOS runners compile the Apple silicon and Intel binaries with the Xcode macOS SDK. The packaging job combines them with `lipo` and verifies both architectures. [cargo-packager](https://github.com/crabnebula-dev/cargo-packager) makes every package except the RPM, from the `[package.metadata.packager]` settings in [crates/gitcraft/Cargo.toml](crates/gitcraft/Cargo.toml). [cargo-generate-rpm](https://github.com/cat-in-136/cargo-generate-rpm) makes the RPM from `[package.metadata.generate-rpm]`. The workflow signs the updater bundles, checks that all expected assets are present, and verifies signatures with the app's public key before publishing to [GitHub Releases](https://github.com/MystifiedSky/GitCraft/releases/latest). Until that succeeds, installed copies continue to see the previous release.

For a macOS packaging rehearsal, dispatch **macos-dry-run** from the branch to test. It builds at the base version, checks both architectures, and uploads an unsigned universal DMG as a workflow artifact.

Use **preview** for changes that benefit from testing on installed builds. Share the prerelease URL with volunteers and ask them to exercise the changed workflows on disposable repositories. Preview releases omit the updater manifest and the stable updater stays on the latest stable release. Preview users can reinstall the current stable version manually. The updater offers stable again once its version is newer than the installed preview.

When a preview is ready for everyone, dispatch **stable** on `main` after verifying that its tip is the commit you tested. The stable run builds a new version and publishes its updater manifest. Treat a different tip as a new candidate.

Use **Re-run failed jobs** in Actions to retry a release with its original build version. A retry skips publication if that version or a higher one has already shipped. Use **Run workflow** on `main` for a fresh build and version calculation. If an upload failed, the incomplete draft uses a run-specific name and can be reused by that run. To raise the minimum version or start a new version series, set the base with `node scripts/set-version.mjs <version>` and commit the changed manifests and lockfiles.

## Changelog

Each pull request adds its entry as a file in [changelog.d](changelog.d/README.md), named `<name>.<category>.md`, so pull requests do not conflict over the lines of `CHANGELOG.md`. Bullets written under `## [Unreleased]` in `CHANGELOG.md` are read too. At publication, the workflow joins the two with `node scripts/changelog-release.mjs assemble`, once for the release commit and once for the previous published stable tag, and compares the results. The GitHub release page groups new entries under **What's Changed** and ends with **Full Changelog**, which compares those tags. This also works when several releases queue up before the changelog is archived. A preview and its eventual stable release can show the same changes because both compare against the last stable version.

For a larger release, enter an optional Markdown overview in the **highlights** field of the Release workflow. Use it to explain the release's theme, point readers to a feature guide, or give a short preview of upcoming work. Keep the overview brief and leave the detailed bullets in the changelog. Enter the overview again when dispatching the stable run if you want it on both releases.

Keep each entry focused on the change users will notice. A `changelog.d` file needs no link: the release takes the pull request number from the title of the commit that added the file, which GitHub ends with `(#123)` for a squash merge. For a bullet written directly in `CHANGELOG.md`, or a pull request merged another way, append the link once the pull request has a number. Use a separate parenthesized link for each PR if several shipped the same change. Leave direct commits without a PR unlinked.

```markdown
- Install the Linux RPM on Fedora and RHEL. ([#42](https://github.com/MystifiedSky/GitCraft/pull/42))
```

These links go into release notes with the entry. GitHub supplies author credit and a **New Contributors** section when it identifies the linked PRs and first contributions in the release range. The release keeps its curated entries and links if GitHub's credit lookup fails. Adding a link to an already shipped bullet does not publish it again. If the link is added to a bullet in `CHANGELOG.md` after publication but before archiving, the dated section keeps it. A `changelog.d` file is archived as it was at the release tag, so a link typed into one afterwards is not kept; the pull request number from the commit that added the file is.

To review the formatted page locally, assemble the changelog of the previous stable tag and of the commit to release (in a clone with the tags and the history), then run the last command with the real tag names. The optional sixth argument is a file containing GitHub-generated release Markdown for the same range. Set the `RELEASE_HIGHLIGHTS` environment variable to include your overview.

```sh
node scripts/changelog-release.mjs assemble vPREVIOUS MystifiedSky/GitCraft > previous-changelog.md
node scripts/changelog-release.mjs assemble HEAD MystifiedSky/GitCraft > current-changelog.md
node scripts/changelog-release.mjs publish-notes current-changelog.md previous-changelog.md MystifiedSky/GitCraft vNEXT vPREVIOUS
```

Archive dated sections in a changelog pull request, oldest release first. For each release, save the assembled changelog of its tag and of its previous published tag as UTF-8 files (`node scripts/changelog-release.mjs assemble <tag> MystifiedSky/GitCraft > <file>`), then run `node scripts/changelog-release.mjs record <version> MystifiedSky/GitCraft <released-changelog> --previous <previous-changelog> --date <publication-date>`. Then run `node scripts/changelog-release.mjs retire <tag>` to delete the `changelog.d` files that shipped in that release, so the next archive does not list them again; a file edited since the release stays. Entries added after the released commit stay under Unreleased or in `changelog.d`. Leave already published entries as written until they are archived so the workflow can recognize them in the next release. Describe distinct changes with specific wording so two different changes do not look like duplicate entries.

## Updating installed copies

GitCraft checks GitHub Releases at startup and every hour while it’s open. When it finds a newer version, it downloads the update and verifies the signature using the public key built into the app. Checks continue while an update is ready. The bottom-right **Update to** button shows the downloaded version. Clicking it checks the stable feed again, downloads a newer signed installer if needed, then prompts about unsaved edits before restarting. If the latest release cannot be verified, the app stays open so you can retry. If a stable release is withdrawn, use **File → Check for Update** to replace a pending download with the corrected signed release, provided it is still newer than your installed version. Turn off **Automatically download GitCraft updates** in **Preferences → General** to stop background checks and downloads. **File → Check for Update** still works with the setting off.

Install a published release once if your current build predates the signing key. The update feed (`latest.json`), the signatures and the installer names keep the format earlier releases read, so copies installed before GitCraft became a native app update to it too. Linux AppImage builds update in place. DEB and RPM installations ask for administrator permission through the system policy prompt, install the matching package, and restart GitCraft. DEB and RPM copies from before this support have to install it manually once; later releases update themselves.

Update signing is separate from Windows Authenticode signing and Apple notarization. First-time installations may still show platform security prompts.

## Signing key

The repository already has the public key in [crates/gitcraft-core/src/updates.rs](crates/gitcraft-core/src/updates.rs) and the corresponding `TAURI_SIGNING_PRIVATE_KEY` and `TAURI_SIGNING_PRIVATE_KEY_PASSWORD` Actions secrets (named for the tool that first made them; the release workflow passes them to cargo-packager). Keep a backup of that same private key and its password in a secure location. Replacing the key would require users to install a new build manually before receiving more updates.

For a new repository or restoration, install cargo-packager (`cargo install cargo-packager --locked --version 0.11.8`) and run `powershell -ExecutionPolicy Bypass -File scripts/setup-updates.ps1` from the app checkout. Use the existing key and its password when restoring this repository.
