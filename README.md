<p align="center">
  <img src="icons/128x128.png" width="96" height="96" alt="GitCraft application icon">
</p>

<h1 align="center">GitCraft</h1>

<p align="center">
  <b>Your repository, from the big picture to the last changed line.</b><br>
  Explore history, review changes, manage branches, and resolve conflicts<br>
  in one beautifully organized, open-source desktop app.
</p>

<p align="center">
  <a href="https://github.com/MystifiedSky/GitCraft/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/MystifiedSky/GitCraft?style=flat-square&color=20a5b5"></a>
  <a href="https://github.com/MystifiedSky/GitCraft/actions/workflows/release.yml"><img alt="Build and release workflow" src="https://github.com/MystifiedSky/GitCraft/actions/workflows/release.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="License: GPL-3.0-only" src="https://img.shields.io/badge/license-GPL--3.0--only-555?style=flat-square"></a>
  <a href="#download"><img alt="Windows · Linux · macOS" src="https://img.shields.io/badge/Windows%20%C2%B7%20Linux%20%C2%B7%20macOS-desktop-357ec7?style=flat-square"></a>
  <br>
  <a href="https://sonarcloud.io/project/overview?id=MystifiedSky_GitCraft"><img alt="Scanned by SonarCloud" src="https://img.shields.io/badge/Scanned_by-SonarCloud-4b9fd5?style=flat-square&logo=sonarqubecloud&logoColor=white"></a>
  <a href="https://sonarcloud.io/project/overview?id=MystifiedSky_GitCraft"><img alt="SonarCloud quality gate" src="https://sonarcloud.io/api/project_badges/measure?project=MystifiedSky_GitCraft&metric=alert_status"></a>
  <a href="https://coderabbit.ai"><img alt="Reviewed by CodeRabbit" src="https://img.shields.io/coderabbit/prs/github/MystifiedSky/GitCraft?style=flat-square&label=Reviewed%20by%20CodeRabbit&logo=coderabbit"></a>
</p>

<p align="center">
  <a href="https://github.com/MystifiedSky/GitCraft/releases/latest"><b>Download GitCraft</b></a> ·
  <a href="#features">Features</a> ·
  <a href="CONTRIBUTING.md#build-from-source-and-package">Build from source</a> ·
  <a href="docs/AI.md">AI setup</a> ·
  <a href="CHANGELOG.md">Changelog</a> ·
  <a href="CONTRIBUTING.md">Contribute</a> ·
  <a href="https://discord.gg/BsUgBu65YG">Discord</a>
</p>

<p align="center">
  <img width="100%" alt="GitCraft desktop with repository tabs, branch and tag labels, a commit graph, adjustable history columns, and the staging panel" src="docs/images/gitcraft-desktop.png">
  <br>
  <sub>Your branches, history, and changes — together in one clear view.</sub>
</p>

## Features

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>See the whole story</h3>
      Follow branches and merges through a colorful commit graph. Search by message, author, or commit, inspect changes, and trace a file's history with blame and comparisons. Choose the columns and branches you want to see.
    </td>
    <td width="50%" valign="top">
      <h3>Make every commit count</h3>
      Review diffs inline or side by side. Stage exactly what belongs together — whole files, individual hunks, or selected lines — then write, amend, or compose your commit without leaving the app.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Move confidently between branches</h3>
      Create and switch branches, merge, rebase, cherry-pick, and set work aside with stashes. Resolve conflicts in a three-pane editor, plan interactive rebases, and undo or redo supported local operations.
    </td>
    <td width="50%" valign="top">
      <h3>Bring your AI</h3>
      Generate commit and stash messages, explain changes, draft pull requests, and get help resolving conflicts. Connect your ChatGPT, Claude, or GitHub Copilot subscription through its CLI, an API provider, or a local model. AI is optional, with models configurable for each helper.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Keep every project within reach</h3>
      Work across repository tabs, favorites, workspaces, and profiles. Manage worktrees and submodules, open the built-in terminal, and pick up saved coding-agent sessions in their own worktrees.
    </td>
    <td width="50%" valign="top">
      <h3>Stay connected to your team</h3>
      Work with pull requests and issues through GitHub, GitLab, Bitbucket, Azure DevOps, Jira, and Trello integrations. Fetch, pull, and push using your existing Git setup, with an activity log when you want the details.
    </td>
  </tr>
</table>

**More tools, fewer interruptions.** Git LFS, sparse checkout, tags, patch import and export, early conflict checks, a command palette, four themes, and preferences for your editor, terminal, SSH, and signing. Signed updates download in the background and are ready when you restart.

### Connect a self-hosted Forgejo instance

In **Preferences ? Integrations ? Forgejo (Self-Hosted)**, enter your instance's public HTTPS URL, such as `https://git.example.com/forgejo`. Include the port and reverse-proxy path if your instance uses them. Generate a personal access token under **Settings ? Applications** on your Forgejo instance and save it in GitCraft. Grant the permissions needed for the repositories and actions you use. Enter your Forgejo username for Git operations over HTTPS, or use your existing SSH key for an SSH remote.

Choose **Forgejo (Self-Hosted)** in Clone or Initialize a Repository. GitCraft also recognizes matching remotes in repositories you've already opened and uses the integration for their pull requests and issues.

## Download

GitCraft is available for **Windows, Linux, and macOS**.

| Windows | Linux | macOS |
| --- | --- | --- |
| x64 · Installer or MSI<br>ARM64 · Installer | x64 & ARM64 · AppImage, DEB, or RPM | Intel & Apple silicon · Universal DMG |

<p align="center">
  <a href="https://github.com/MystifiedSky/GitCraft/releases/latest"><b>Get the latest release →</b></a>
</p>

Install Git and make sure it is available on `PATH`, then launch GitCraft and open a repository — or clone one to get started. Your existing Git credentials and configuration work with GitCraft.

Want AI assistance? Follow the [AI setup guide](docs/AI.md) to connect your preferred provider, discover available models, and configure your helpers.

## Make it yours

Choose a theme, shape the graph, and set up the tools that fit your workflow. GitCraft's Preferences bring Git, SSH, signing, external editors, terminals, AI providers, and repository settings together in one place.

GitCraft is available in English, Spanish, French, Simplified Chinese and Traditional Chinese. To help translate it into your language, see [docs/TRANSLATING.md](docs/TRANSLATING.md).

See [Preferences and application files](docs/STORAGE.md) for storage locations, Linux XDG overrides, and migration from `~/GitCraft`.

Use the [VS Code companion extension](extensions/vscode/README.md) to open your repository in GitCraft, browse changes, and compare the active file with an earlier revision.

## Community

[Join the GitCraft Discord](https://discord.gg/BsUgBu65YG) to ask questions, share tips, or talk through feature ideas. For bug reports and feature requests you want tracked, use [GitHub Issues](https://github.com/MystifiedSky/GitCraft/issues).

## Contributing

[Find a first issue](https://github.com/MystifiedSky/GitCraft/labels/good%20first%20issue) or see the [roadmap](docs/ROADMAP.md). First issues include docs, translations, and platform verification.

Try the [sample repository walkthrough](docs/quickstart.md) to inspect a commit and its diff. See the [desktop smoke tests](TESTING.md#desktop-smoke-test) for platform-specific checks.

Code, documentation, and feedback are welcome. See the [contributing guide](CONTRIBUTING.md) to build from source and get involved, or use the [code map](docs/ARCHITECTURE.md) to find the relevant files.

Explore the [contributor roles and milestones](GOVERNANCE.md) or see how to add your name to the [contributor credits](CONTRIBUTORS.md).

## License

GitCraft is free and open source under [GPL-3.0-only](LICENSE). Copyright © 2026 the GitCraft contributors. Third-party dependencies and bundled fonts retain their respective licenses.
