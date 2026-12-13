# VS Code config workspace

This folder is a workspace for editing my VS Code config. The real files live
elsewhere; edit them in place.

## Files

- Settings: `~/Library/Application Support/Code/User/settings.json`
- Keybindings: `~/Library/Application Support/Code/User/keybindings.json`
- Both are JSONC (comments allowed). Prettier formats them on save.
- Ignore `globalStorage/`, `workspaceStorage/` and `History/` under `Code/User`:
  they hold app state, not config.

## Editing Rules

- Append new settings.json keys at the end of the file.
- No backups before edits; show the diff instead.
- Don't edit the app bundle or `~/.vscode/extensions`; read them only.

## Looking Things Up

- Built-in defaults and internal constants: grep
  `/Applications/Visual Studio Code.app/Contents/Resources/app/out/vs/workbench/workbench.desktop.main.js`
  (minified; use `grep -o -E '.{150}<term>.{150}'`).
- Extension settings:
  `~/.vscode/extensions/<publisher>.<name>-<version>/package.json` under
  `contributes.configuration`.
- Installed extensions: `code --list-extensions --show-versions`.

## Custom UI Style (subframe7536.custom-ui-style Extension)

- Docs: `~/.vscode/extensions/subframe7536.custom-ui-style-*/README.md` (the
  installed version).
- UI CSS goes in `custom-ui-style.stylesheet`; user runs "Custom UI Style:
  Reload" to apply.
