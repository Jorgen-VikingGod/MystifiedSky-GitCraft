# GitCraft for Visual Studio Code

Use GitCraft from a trusted local VS Code 1.91 or newer workspace with the built-in Git extension enabled. Browse changes and history directly in VS Code, or open the repository in the [GitCraft desktop app](https://github.com/ThyMystifiedSky/GitCraft/releases).

## Try it locally

From this directory with Node.js 22 or newer installed, run the following commands.

```sh
npm test
npx --yes @vscode/vsce@4.1.1 package --no-dependencies --out gitcraft.vsix
code --install-extension gitcraft.vsix
```

Reload VS Code. In **User Settings**, select **GitCraft › Executable Path** and enter the absolute path of your trusted GitCraft executable if it is outside the standard install folders. On macOS select the executable inside the application bundle. On Windows choose the .exe file. Workspace settings cannot override this value.

## Before opening a repository

GitCraft desktop enables auto-fetch by default. Opening a repository may contact its remotes and update remote-tracking branches, even if another remote fails. The first desktop launch prompts you to confirm the selected folder. To disable automatic fetching before opening it, cancel the prompt, quit GitCraft and run `gitcraft --new-window` without a folder. Use the full executable path if necessary. This opens a blank window without restoring saved repositories. Set **Preferences > General > Auto-Fetch Interval** to **0**, close the window and run the command again. This stops future automatic fetches. It cannot cancel a fetch in progress or undo earlier ref updates.

## Commands

- **GitCraft: Open Repository in GitCraft** opens the repository containing the active file or Explorer item. When no repository is active, choose one from the open repositories.
- **GitCraft: Browse Repository Changes** lists conflicts, staged, working tree and untracked changes from VS Code's Git extension. Select a file to open it. Deleted files open at HEAD when available.
- **GitCraft: Compare File with History** shows up to 50 commits for the current path. Choose one to compare its file with the current working file. The editor title bar also has a History button.

The desktop launcher receives only the repository folder. Repository changes and file history stay in VS Code. History follows the current path and may not include older names or revisions where the file was absent. Remote and virtual workspaces aren't supported. The extension has no runtime packages, background polling or custom Git process.

## Manual check

Open a trusted local repository with two commits touching the same file. Run the history command from its editor and compare an older revision. Edit the file, stage part of the change, and check the two entries in Browse Repository Changes. From Explorer open the repository in GitCraft. Repeat from another repository in a multi-root workspace and verify the correct tab opens.
