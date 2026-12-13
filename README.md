<p align="center">
  <img src="icons/128x128.png" width="88" height="88" alt="">
</p>

<h1 align="center">GitCraft</h1>

<p align="center">
  <strong>A free, open-source Git client for Windows, macOS, and Linux.</strong><br>
  Follow a branch through a merge, find the commit behind a line, and stage just the changes you want.
</p>

<p align="center">
  <a href="https://github.com/ThyMystifiedSky/GitCraft/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/ThyMystifiedSky/GitCraft?style=flat-square&amp;color=20a5b5"></a>
  <a href="https://github.com/ThyMystifiedSky/GitCraft/actions/workflows/release.yml"><img alt="Build and release workflow" src="https://github.com/ThyMystifiedSky/GitCraft/actions/workflows/release.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="License: GPL-3.0-only" src="https://img.shields.io/badge/license-GPL--3.0--only-555?style=flat-square"></a>
  <a href="#download"><img alt="Windows · Linux · macOS" src="https://img.shields.io/badge/Windows%20%C2%B7%20Linux%20%C2%B7%20macOS-desktop-357ec7?style=flat-square"></a>
  <br>
  <a href="https://sonarcloud.io/project/overview?id=MystifiedSky_GitCraft"><img alt="Scanned by SonarCloud" src="https://img.shields.io/badge/Scanned_by-SonarCloud-4b9fd5?style=flat-square&amp;logo=sonarqubecloud&amp;logoColor=white"></a>
  <a href="https://sonarcloud.io/project/overview?id=MystifiedSky_GitCraft"><img alt="SonarCloud quality gate" src="https://sonarcloud.io/api/project_badges/measure?project=MystifiedSky_GitCraft&amp;metric=alert_status"></a>
  <a href="https://coderabbit.ai"><img alt="Reviewed by CodeRabbit" src="https://img.shields.io/coderabbit/prs/github/ThyMystifiedSky/GitCraft?style=flat-square&amp;label=Reviewed%20by%20CodeRabbit&amp;logo=coderabbit"></a>
</p>

<p align="center">
  <a href="https://github.com/ThyMystifiedSky/GitCraft/releases/latest"><strong>Download GitCraft</strong></a> ·
  <a href="#try-the-sample-project">Try the sample</a> ·
  <a href="#features">Features</a> ·
  <a href="#contributing">Contribute</a> ·
  <a href="https://discord.gg/BsUgBu65YG">Discord</a>
</p>

![GitCraft showing the Trailhead repository with four local branches, a merge graph, and a README change staged separately from a search filter](docs/images/gitcraft-desktop.png)

## Download

Install [Git 2.38 or newer](https://git-scm.com/downloads), then **[download GitCraft from the latest stable release](https://github.com/ThyMystifiedSky/GitCraft/releases/latest)**. Look under **Assets** for the file that matches your computer.

| Platform | What to download |
| --- | --- |
| Windows | Choose `x64-setup.exe` for most PCs or `arm64-setup.exe` for Windows on ARM. An x64 MSI is also available. |
| macOS | The universal `.dmg` works on Apple silicon and Intel Macs. |
| Linux | Choose an AppImage, `.deb`, or `.rpm` for x64 or ARM64. |

GitCraft is a native desktop app built in Rust. It uses your installed Git. If it can't find Git, check that `git --version` works in a terminal. You can explore a local repository without signing in to a hosting service or setting up AI.

### Try the sample project

On the Start screen, choose **Try the sample project**. GitCraft creates a local repository where you can experiment without touching your own work.

1. Select **fix(api): add request timeout** in the graph.
2. Open `src/api.rs` in **Commit Details** to see the added line in green.
3. Switch to **Split View** to compare both versions, then **File View** to read the whole file at that commit.

[Follow the sample walkthrough](docs/quickstart.md) · [See what's new](https://github.com/ThyMystifiedSky/GitCraft/releases) · [Read the changelog](CHANGELOG.md)

## Features

The screenshots show the latest code on `main`. Check the [release notes](https://github.com/ThyMystifiedSky/GitCraft/releases/latest) for what's in the stable build.

### Turn a messy working directory into focused commits

Say you're adding an accessibility filter to a trail guide and notice the results should list shorter hikes first. Both edits are in the same file. Compare the changes side by side, stage the filter lines, and leave the sorting change for a separate commit.

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="docs/images/gitcraft-split.png"><img src="docs/images/gitcraft-split.png" alt="Split diff showing an accessibility filter and a separate change to the sort order"></a>
      <strong>Review a change</strong><br>
      Switch between hunk, inline, and split diffs. Search only added or removed lines and stage a selection.
    </td>
    <td width="50%" valign="top">
      <a href="docs/images/gitcraft-blame.png"><img src="docs/images/gitcraft-blame.png" alt="Inline blame showing the author and commit beside each line of the trail search code"></a>
      <strong>Find out why a line changed</strong><br>
      Turn on inline blame to see the author and commit. Open file history to compare earlier revisions.
    </td>
  </tr>
</table>

### Keep your place when plans change

- **Switch tasks.** Stash unfinished edits or open a second worktree to handle a hotfix. Group repositories into workspaces and switch between tabs.
- **Untangle a merge.** Compare both sides in the conflict editor, edit the result, and undo individual resolutions. Use interactive rebase to reorder or combine commits.
- **Protect local work.** Preview changes before discarding them, recover unsaved drafts after a crash, and undo or redo supported local Git operations.
- **Review with your team.** Read pull requests, comment on individual lines, and track which files you've reviewed. GitCraft remembers review progress across restarts for the same comparison.

## Make it yours

| If you use… | What you can do |
| --- | --- |
| VS Code | Use installed color themes for syntax highlighting and optionally the window. The [companion extension](extensions/vscode/README.md) can open GitCraft, browse changes, and compare file revisions from VS Code. |
| A terminal | Run commands in the built-in terminal and inspect GitCraft's operations in the activity log. |
| Hosted projects | Connect GitHub, GitLab, Bitbucket, Azure DevOps, Gitea, Codeberg, or self-hosted Forgejo. Jira and Trello integrations are available too. |
| AI assistants | Optionally draft commit messages, explain diffs, or get help resolving conflicts. The [AI setup guide](docs/AI.md) covers subscription CLIs, API providers, and local models. |

<details>
<summary><strong>Connect a self-hosted Forgejo instance</strong></summary>

1. In **Preferences → Integrations → Forgejo (Self-Hosted)**, enter the public HTTPS URL, such as `https://git.example.com/forgejo`. Include the port and reverse-proxy path if applicable.
2. On Forgejo, open **Settings → Applications** and generate a personal access token with the permissions you need. Save it in GitCraft.
3. Enter your Forgejo username for Git over HTTPS, or use your existing SSH key for an SSH remote.

Select Forgejo when cloning or initializing a repository. GitCraft also recognizes matching remotes in open repositories for pull requests and issues.

</details>

GitCraft is available in English, Spanish, French, Simplified Chinese, and Traditional Chinese. See [preferences and application files](docs/STORAGE.md) for storage locations and Linux XDG settings.

## Contributing

**A good first contribution can start with the sample project.** Try the walkthrough and tell us where you got stuck, improve a translation, or reproduce a bug on your platform.

| Start here | How to help |
| --- | --- |
| [Documentation](docs/quickstart.md) | Fix an unclear step or add a [screenshot using sample data](TESTING.md#scripted-screenshots-without-a-display). |
| [Translations](docs/TRANSLATING.md) | Review a phrase in context or help add a language. |
| [Desktop testing](TESTING.md#desktop-smoke-test) | Try a workflow and [report what happened](https://github.com/ThyMystifiedSky/GitCraft/issues/new/choose) with your OS, Git, and GitCraft versions. |
| [Rust development](docs/ARCHITECTURE.md) | Use the code map to find the relevant module. Check [open issues](https://github.com/ThyMystifiedSky/GitCraft/issues) and the [roadmap](docs/ROADMAP.md) before starting a larger change. |

### Run from source

Install [the build prerequisites for your platform](CONTRIBUTING.md#build-and-check-a-change), then run these commands in a terminal.

```sh
git clone https://github.com/ThyMystifiedSky/GitCraft.git
cd GitCraft
cargo run --locked
```

For a pull request, [fork the repository](https://github.com/ThyMystifiedSky/GitCraft/fork) and follow the [contributing guide](CONTRIBUTING.md). It covers tests, translations, changelog entries, and review.

[Contributor credits](CONTRIBUTORS.md) · [Roles and milestones](GOVERNANCE.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Report a security concern privately](SECURITY.md)

## Community

[Join Discord](https://discord.gg/BsUgBu65YG) to ask questions and share workflows. Use [GitHub Issues](https://github.com/ThyMystifiedSky/GitCraft/issues/new/choose) for bugs and feature requests.

If GitCraft helps you, **star the repository** so you can find it again. You can also watch the repository for new releases.

## License

GitCraft is free and open source under [GPL-3.0-only](LICENSE). Copyright © 2026 the GitCraft contributors. Third-party dependencies and bundled fonts retain their respective licenses.
