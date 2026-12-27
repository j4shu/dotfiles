## Dotfiles (managed with [yadm](https://yadm.io))

- Use `yadm` like `git`; the work tree is `$HOME`. `yadm ls-files` (from `~`) lists what's tracked.
- Add files by explicit path. The repo (`j4shu/dotfiles`) is public: never add secrets, such as `gh/hosts.yml`.
- To remove a file, run `yadm rm --cached <file>`, which only stops tracking it. If I want it gone from disk too,
  `trash <file>` after. Never run `yadm rm` without `--cached`: it deletes the real files, and with `-r` a whole
  folder's.
- `~/README.md` lists my tools and apps. When you install or remove one, update it.

## VS Code

- Edit `settings.json` and `keybindings.json` in `~/Library/Application Support/Code/User`. Ignore `globalStorage/`,
  `workspaceStorage/` and `History/`: they're app state.
- The app bundle and `~/.vscode/extensions` are read-only. An extension's settings are in its `package.json`, under
  `contributes.configuration`.
- For built-in defaults, grep
  `/Applications/Visual Studio Code.app/Contents/Resources/app/out/vs/workbench/workbench.desktop.main.js` (minified;
  use `grep -o -E '.{150}<term>.{150}'`).
