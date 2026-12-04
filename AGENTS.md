# GitCraft agent instructions

This directory is the root of the public GitCraft app repository. Use its Git history and tags when preparing app commits and release notes.

## Follow the architecture and dependency policy

Apply the [architecture and dependency policy](docs/ARCHITECTURE_POLICY.md) when planning and implementing changes. Improve existing core workflows and consider External Tools for optional alternatives. For a core subsystem replacement, document the decision in the PR and obtain explicit maintainer approval there before merge. Explain dependency changes, keep `Cargo.lock` in sync, and use locked Cargo commands for verification.

## Track bugs and optimizations

Use [BUGS_AND_OPTIMIZATIONS.md](BUGS_AND_OPTIMIZATIONS.md) as a concise checklist of unresolved work only. Check existing IDs and Git history before adding findings or starting a fix; do not reuse retired IDs. Verify the original failure and record regression evidence in the fix commit or work summary, then remove completed entries. Keep pending validation concise. Do not accumulate completion checkpoints, rejected candidates or historical narratives in the checklist; Git preserves that history. Use [TESTING.md](TESTING.md) for reproducible validation steps.

## Maintain the changelog

- Review [CHANGELOG.md](CHANGELOG.md) before every app commit. Include an entry in the same commit for every notable change to the app or how it is built, installed, or updated. Describe what users or contributors will notice in plain language. Skip entries for changes with no notable effect, such as formatting or test-only edits.
- Follow [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Put pending changes under `## [Unreleased]`, using only the applicable categories: `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed`, and `Security`. Keep dated releases newest first and link them to the GitHub release or comparison.
- Add new entries under `## [Unreleased]`. The Release workflow compares the release commit with the previous published tag, so published bullets should stay as written until archived. Use the procedure in [RELEASING.md](RELEASING.md) to archive shipped entries in dated sections through a pull request.
- Once a pull request has a number, link it at the end of its changelog bullet using the format in [RELEASING.md](RELEASING.md#changelog).
- A maintainer dispatches the Release workflow on `main` to build a preview or stable release and adds the workflow run number to the patch component of the base version in `Cargo.toml` (`[workspace.package]`), so several commits pushed together share one version, and failed runs or manual dispatches can consume run numbers. Check the published version with `gh release view -R MystifiedSky/GitCraft` rather than guessing it.
