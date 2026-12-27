# Config

My macOS config files, tracked in place with [yadm](https://yadm.io).

- `~/README.md` lists my installed tools and apps. When you install or remove one for me, update its `brew install` line
  and tools list.

## Dotfiles

- yadm is git with `$HOME` as the work tree: use `yadm` in place of `git`, with the same subcommands.
- `yadm ls-files` (run from `~`) lists what's tracked. `yadm status` hides untracked files.
- Add files by explicit path, never a whole folder.

## VS Code

The real files live outside `~/.config`; edit them in place.

### Files

- Settings: `~/Library/Application Support/Code/User/settings.json`
- Keybindings: `~/Library/Application Support/Code/User/keybindings.json`
- Both are JSONC (comments allowed). Prettier formats them on save.
- Ignore `globalStorage/`, `workspaceStorage/` and `History/` under `Code/User`: they hold app state, not config.

### Editing Rules

- Append new settings.json keys at the end of the file.
- No backups before edits; show the diff instead.
- Don't edit the app bundle or `~/.vscode/extensions`; read them only.

### Looking Things Up

- Built-in defaults and internal constants: grep
  `/Applications/Visual Studio Code.app/Contents/Resources/app/out/vs/workbench/workbench.desktop.main.js` (minified;
  use `grep -o -E '.{150}<term>.{150}'`).
- Extension settings: `~/.vscode/extensions/<publisher>.<name>-<version>/package.json` under
  `contributes.configuration`.
- Installed extensions: `code --list-extensions --show-versions`.
