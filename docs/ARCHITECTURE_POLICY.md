# Architecture and dependency policy

This policy applies to every GitCraft contribution, including changes written with AI and updates proposed by automation. Its purpose is to keep GitCraft independently maintainable while making good use of open-source libraries and optional tools. See the [code map](ARCHITECTURE.md) for the current implementation.

## Keep core workflows under GitCraft's control

GitCraft owns the behavior, integration, and recovery paths for its core workflows. These include the following areas.

- Git operations and repository management, including staging, unstaging, stashing, reverting, commits, and history.
- The internal editor, diff rendering and comparison, and conflict resolution.
- Authentication and credential management, including how credentials are selected, stored, and passed to other components.
- The desktop UI and user workflows, preferences, configuration, and application data.

The native desktop crate, [`gitcraft`](../crates/gitcraft), owns the interface and coordinates user workflows. [`gitcraft-core`](../crates/gitcraft-core) implements repository operations, hosting, AI, and terminal services independently of the UI. The backend runs the configured Git executable and uses platform credential stores. Those are existing parts of the architecture. Owning a workflow means GitCraft controls how those components are used, what guarantees the user gets, and how failures are handled.

Start by improving the existing implementation. Replacing or removing a core subsystem requires a documented architectural decision and explicit maintainer approval in the pull request **before merge**. Examples include making an external application the only way to edit a file or delegating the whole staging or authentication workflow to an outside project. Using a specialized library inside a GitCraft-owned workflow can be a good choice.

## Choose dependencies that earn their place

Use third-party libraries where they provide meaningful benefits. UI and rendering frameworks, syntax highlighting and parsing, serialization and compression, networking and cryptography, platform APIs, and specialized algorithms are all appropriate uses. The existing egui and Craft libraries, syntax highlighters, and HTTP and credential-store libraries are examples. Keep integration boundaries clear so the rest of GitCraft can evolve and a dependency can be replaced when needed.

Explain the purpose and scope of each dependency addition in the pull request. A significant addition or update needs a focused review. Treat changes as significant when they introduce substantial transitive dependencies, a new source or fork, new build-time code or privileged access, a meaningful license or platform change, or a material effect on user workflows or resource use. Use these criteria in the review.

- **Security and provenance.** Verify the source, publisher, revision, maintenance history, and relevant advisories. Review changed transitive dependencies and enabled features where they affect what is built, shipped, or executed.
- **Licensing.** Check compatibility with GitCraft's [GPL-3.0-only license](../LICENSE), including applicable transitive dependencies, binaries, and assets. Record the source and license and retain required notices.
- **Cost and compatibility.** Consider dependency size and complexity, build and runtime cost, and support for GitCraft's Windows, Linux, and macOS targets.
- **Maintenance and exit.** Consider upstream stability, who will maintain the integration, and whether GitCraft could replace, patch, fork, or vendor the dependency if upstream changes.

Routine updates and small changes can use a short PR explanation and the usual review. When a contributor proposes replacing internal functionality with a project they maintain, disclose the relationship and have a maintainer uninvolved with that project independently assess the alternatives and long-term ownership. Apply the same review standard to all projects and contributors.

## Add optional tools alongside native functionality

When another project offers an alternative to a native feature, first consider **Preferences → External Tools**. GitCraft already supports launching configured editors and terminals, and invoking `git difftool` and `git mergetool` when the user asks. Follow the existing [launcher implementation](../crates/gitcraft-core/src/external.rs) and [External Tools preferences](../crates/gitcraft/src/app/prefs_ui.rs).

An optional tool must leave the native workflow available. Users must be able to configure or remove the choice and return to the native workflow. GitCraft must remain fully functional without optional tools installed. When a tool is missing or fails to launch, explain what happened and keep the native workflow available.

Launch only a tool selected or authorized by the user. An integration must never automatically download or run an unapproved third-party binary. Review the arguments, working directory, and data passed to the tool. Keep the integration small enough to maintain and test.

## Review dependency updates and the build supply chain

- Commit the workspace [`Cargo.lock`](../Cargo.lock) and keep it in sync with the manifests. Official CI and release builds must resolve Rust dependencies with `--locked`. Keep lockfile changes focused and explain unexpected transitive changes.
- Significant additions and updates must receive maintainer review before merge. Updates touching authentication, credentials, cryptography, network trust, untrusted input, or executable code in CI, packaging, or releases require an explicit maintainer review of the current revision. Dependabot and CI results help reviewers evaluate the change. Security-sensitive dependency changes must never auto-merge without that review, including when a maintainer can bypass a branch rule.
- Check what a dependency can do at build time and at runtime. Review build scripts, procedural macros, install hooks, actions, and packaging tools for process execution and access to the network, filesystem, environment, credentials, and signing keys. Include changed transitive code that can run with those privileges. Use the least access needed.
- Consider exact version or commit pins, a controlled fork, or vendoring when the risk justifies it. Record the upstream source, rationale, owner, update plan, and when a temporary patch or fork should be retired. Update coordinated pins together, as the workspace does for Craft libraries and the egui and winit patches.
- Use the private reporting process in [SECURITY.md](../SECURITY.md) for sensitive findings. Keep reviewer evidence free of credentials and private repository data.

The [Tests workflow](../.github/workflows/test.yml) runs locked tests on three platforms and runs `cargo audit` on Linux. The [release](../.github/workflows/release.yml) and [packaging](../.github/workflows/package-release.yml) workflows use locked builds and pin third-party actions and key packaging tools. [Dependabot](../.github/dependabot.yml) proposes Cargo and GitHub Actions updates for review. These safeguards cover known risks and reproducible Rust dependency resolution. Reviewers still need to assess licenses, provenance, newly introduced capabilities, and tooling outside the workspace lockfile.

## Record architectural decisions

For a significant architectural change, record the decision in the PR or summarize and link to an existing issue or design note. A single focused write-up is enough if it covers the following points.

1. The problem, affected workflows, and why improving the current implementation is insufficient.
2. The alternatives considered, including an optional integration, and the advantages and disadvantages of the proposal.
3. Security, performance and resource use, license compatibility, and effects on Windows, Linux, and macOS.
4. Long-term maintenance ownership, the migration plan for users and existing data, and how to roll back safely.

Record explicit maintainer approval in the pull request before merging any major architectural change, including a core subsystem replacement. If the approach changes materially after approval, update the decision and obtain approval for the revised approach. Follow the normal contributor process for ordinary bug fixes, documentation, and incremental features.
