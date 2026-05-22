# Itachi VS Code Theme

This directory contains the VS Code extension package for `Itachi Dark`.

## Files

- `package.json`: extension metadata used by VS Code and `vsce`
- `themes/itachi-dark-color-theme.json`: generated theme definition

`themes/itachi-dark-color-theme.json` is generated from the Neovim palette and should not be edited by hand.

## Regenerate

From the repository root, run:

```bash
./scripts/build
```

That refreshes the VS Code theme JSON along with the rest of the generated artifacts.

## Build The VSIX

Requirements:

- Node.js
- npm

From this directory, run either:

```bash
npx @vscode/vsce package
```

or install `vsce` globally first:

```bash
npm install -g @vscode/vsce
vsce package
```

This produces a file like `itachi-theme-1.0.0.vsix`.

## Install The VSIX

Command line:

```bash
code --install-extension itachi-theme-1.0.0.vsix
```

Or in VS Code:

1. Open the Command Palette.
2. Run `Extensions: Install from VSIX...`.
3. Select the generated `.vsix` file.

After installation, choose the `Itachi Dark` theme in the theme picker.
