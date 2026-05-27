# Agent Guidelines

## Architecture

Neovim colorscheme plugin, dark-only. TokyoNight-style architecture with `setup()` overrides.

- `lua/itachi/colors/dark.lua` — palette source of truth
- `lua/itachi/theme.lua` — loads colors + groups, sets highlights, returns `(colors, groups, opts)`
- `lua/itachi/groups/init.lua` — auto-loads plugin highlight groups by lazy.nvim detection or `plugins.all`
- `lua/itachi/extra/*.lua` — templates for terminal/tool extras
- `lua/itachi/vsix/` — VS Code theme generator

## Commands

| Command | What it does |
|---------|-------------|
| `./scripts/test` | Run minitest suite (`tests/minit.lua` bootstraps lazy.nvim) |
| `./scripts/palette` | Regenerate `docs/palette.md` and `docs/palette.json` |
| `./generate_extras` | Regenerate all files in `extras/` from templates |
| `./scripts/build` | Full build: palette + extras + vsix package.json/theme |

`scripts/build` runs `scripts/palette` first, then extras, then VS Code assets. Order matters.

## Critical Rules

- **Never edit files in `extras/` directly.** Fix the template in `lua/itachi/extra/<name>.lua`, then run `./generate_extras`.
- **Never edit `vsix/package.json` or `vsix/themes/*.json` directly.** Fix `lua/itachi/vsix/init.lua` or `lua/itachi/vsix/theme.lua`, then run `./scripts/build`.
- Palette changes flow through `lua/itachi/colors/dark.lua` -> `./scripts/build`.

## Testing

Tests require Neovim with lazy.nvim. `tests/minit.lua` looks for `~/projects/lazy.nvim` or downloads it. No other dependencies.

Run focused tests: `nvim -l tests/minit.lua --minitest tests/<file>_spec.lua`

## VS Code Extension

Installable extension lives in `vsix/`. After `./scripts/build`, follow `vsix/README.md` to package the `.vsix`.

## Style Notes

- No build/lint/test CI in this repo — verification is manual `./scripts/test`.
- Generated files are committed; reviewers expect to see regen output in build commits.
- Dark is the only supported style. `setup({ style = "dark" })` is hardcoded in generators.
