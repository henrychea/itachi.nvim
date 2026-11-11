# Repository Guidelines

## Project Overview

Itachi is a TokyoNight-style Neovim colorscheme plugin: warm ash neutrals, crimson accents, pale orange selection. Full dark **and** light support (repo version `1.1.0`; the old "dark-only" claim is stale). The palette tables in `lua/itachi/colors/{dark,light}.lua` are the single source of truth; ~45 terminal/tool extras, palette docs, and a VS Code extension are **generated** from them and committed to the repo.

## Architecture & Data Flow

- **Runtime**: `itachi.setup(opts)` → `config.extend` merges opts → style resolved (`auto` → `Util.is_dark()` OS detection) → `colors.setup(style)` loads palette + derives colors (terminal, diff, git, compat aliases) → `groups.setup(colors, opts)` resolves the group set → `theme.setup` applies `nvim_set_hl` (string values become `{ link = ... }`), sets `g:terminal_color_0..15`, and optionally starts a 5s OS-theme watcher (`auto = true`).
- **Group layer** (`lua/itachi/groups/`): `base`, `kinds`, `semantic_tokens`, `treesitter` always load; per-plugin modules load via `plugins.all` or lazy.nvim detection (`plugins.auto`). Results are cached per style in `stdpath('cache')/itachi-<style>.json`, validated by `vim.deep_equal` against current inputs.
- **Generation pipelines** (all headless nvim, all write into the repo):
  1. `scripts/palette` → `itachi.palette_docs.generate()` → `docs/palette.md` + `docs/palette.json`
  2. `generate_extras` → `lua/itachi/extra/init.lua` driver → `extras/<tool>/itachi_<style>.<ext>`
  3. `scripts/build` step 3 → `lua/itachi/vsix/init.lua` → `vsix/themes/itachi-{dark,light}-color-theme.json` + regenerated `vsix/package.json`
- **Extras driver**: calls `itachi.setup({ style = style, auto = false, plugins = { all = true } })`, injects metadata (`_upstream_url`, `_style_name`, `_name`, `_style`) into the colors table, iterates the sorted `M.extras` registry, and renders each template. `smart` extras (tmux) skip the light pass and omit the style suffix. Per-file `print("[write] " .. fname)` log.

## Key Directories

| Path | Purpose |
|---|---|
| `lua/itachi/colors/` | Palette source of truth (`dark.lua`, `light.lua`) + resolver `init.lua` |
| `lua/itachi/groups/` | Highlight group modules + registry/cache (`init.lua`) |
| `lua/itachi/extra/` | Extras templates + registry driver (`init.lua`) |
| `lua/itachi/vsix/` | VS Code theme generator |
| `lua/lualine/themes/` | Lualine theme factory (`_itachi.lua` + per-style one-liners) |
| `extras/` | Generated output. **Never hand-edit** |
| `docs/` | Generated palette docs. **Never hand-edit** |
| `vsix/` | Generated extension + packaging README. `vsix/package.json` and `vsix/themes/*.json` are regenerated; hand edits get overwritten |
| `tests/` | minitest specs + `minit.lua` bootstrap |
| `scripts/` | `build`, `palette`, `test` |

## Development Commands

| Command | What it does |
|---|---|
| `./scripts/test` | Full minitest suite (needs nvim + lazy.nvim) |
| `nvim -l tests/minit.lua --minitest tests/<file>_spec.lua` | Run one spec file |
| `./scripts/build` | Full build, order matters: palette docs → extras → vsix |
| `./scripts/palette` | Regenerate `docs/palette.md` + `docs/palette.json` |
| `./generate_extras` | Regenerate `extras/` only |
| `cd vsix && npx @vscode/vsce package` | Package the `.vsix` |

Every script requires `nvim` on PATH. The extras build step additionally needs lazy.nvim (`~/projects/lazy.nvim` or network bootstrap) — offline machines fail at that step only.

## Code Conventions & Common Patterns

- **Adding a group**: create `lua/itachi/groups/<name>.lua` returning a table of `{ fg = ..., bg = ..., style = ... }` or string aliases to other groups; set `M.url` metadata; register the lazy.nvim plugin name → module in `groups/init.lua`. Use `Util.blend_bg(c.orange1, ...)` for soft highlights (illuminate, mini_cursorword).
- **Adding an extra**: create `lua/itachi/extra/<name>.lua` with `M.generate(colors[, groups, opts]) -> string`, then add `{ ext = "...", url = "...", label = "..." }` to `M.extras` in `extra/init.lua`. Only `vim` (`subdir = "colors"`, `sep = "-"`) and `tmux` (`smart = true`) need the single-file special fields; `gtk` and `plasma` set `tree = true` and return `{ [relative_path] = contents }` for multi-file theme packages. Regenerate with `./generate_extras`. Templates are `[=[ ... ]=]` long strings with `${token}` / `${nested.token}` placeholders (e.g. `${terminal.black}`, `${git.add}`); `Util.template` (util.lua:76) resolves dotted paths via `vim.tbl_get` and leaves unmatched placeholders **verbatim** — a leftover `${...}` in output means a typo'd key, not a silent skip.
- **Generator modules**: `M.generate(...)` returns a string, `M.setup()` runs dark then light, file self-executes `M.setup()` so it can run as a script. Style order is always dark first, light second. Sort keys before emission for deterministic output.
- **Palette shape**: flat hex keys plus a `git = { add, change, delete }` subtable (dark.lua:25-29). Sources use uppercase hex; derived bright terminal variants come out lowercase via `Util.brighten` — never normalize case in generated files.
- **Setup options** (`README.md:43-63`): `transparent`, `terminal_colors`, `styles = { comments, keywords, functions, variables, sidebars, floats }`, `on_colors(colors)`, `on_highlights(highlights, colors)`.
- **Metadata placeholders** available in templates: `_style_name` ("Itachi Dark"/"Itachi Light"), `_name`, `_style`, `_upstream_url` (extras) / `_repo_url` (vsix).
- **Version**: `Config.version` (`lua/itachi/config.lua:3`) is the single source for `vsix/package.json` version — bump there, not in package.json.

## Important Files

| File | Why it matters |
|---|---|
| `lua/itachi/colors/dark.lua`, `light.lua` | Palette source of truth; every generated artifact derives from these |
| `lua/itachi/theme.lua` | Orchestrator; returns `(colors, groups, opts)`; consumed by extras driver and tests |
| `lua/itachi/extra/init.lua` | Extras registry + generation driver |
| `lua/itachi/groups/init.lua` | Group registry, load strategy, per-style cache |
| `lua/itachi/util.lua` | `template()`, `write()`, blend/brighten helpers, `is_dark()` |
| `lua/itachi/config.lua` | Defaults + `M.version` |
| `scripts/build` | Build entry point (palette → extras → vsix) |
| `tests/minit.lua` | Test + extras bootstrap (lazy.nvim, XDG redirected to `.tests/`) |
| `colors/itachi.lua` | 25-byte colorscheme loader shim (`require('itachi').load()`) |

## Runtime/Tooling Preferences

- Neovim >= 0.8.0; everything runs through `nvim` headless.
- lazy.nvim is the only test dependency (local `~/projects/lazy.nvim` preferred, network fallback).
- **No CI, no linters, no formatters** configured (no `.github/`, stylua, luacheck, editorconfig). Verification is manual: run `./scripts/test`, eyeball regen diffs.
- Generated files are committed; build commits are expected to include regen output. Never edit `extras/`, `docs/palette.*`, or `vsix/` generated files directly — fix the template/generator, then rerun the pipeline.
- `extras/vscode/` is an empty placeholder; VS Code output lives in `vsix/themes/`. `lua/itachi/extra/{aider,ish,terminator,termux,tilix}.lua` exist but are unregistered — don't build on them without registering.
- LuaLS type annotations live in `lua/itachi/types.lua` (`itachi.Highlight`, `itachi.Highlights`, ...).

## Testing & QA

- Harness: `lazy.minit` (`tests/minit.lua`), XDG dirs redirected to gitignored `.tests/`, repo registered as plugin `main = "itachi"`.
- Current coverage is thin: `colorscheme_spec.lua` (asserts `g:colors_name`, `vim.o.background`, `auto` behavior for dark/light) and `groups_spec.lua` (asserts the enabled group set with `plugins.all = false`). No hex-value, terminal-color, extras, or lualine assertions exist yet.
- **Group cache trap**: editing a group module does not invalidate `.tests/cache/nvim/itachi-<style>.json` (cache keys on inputs, not module mtimes). Clear the cache when iterating on group code, or your test runs silently exercise stale highlights.
- **Network trap**: full-suite runs can fetch lazy.nvim updates; add `--offline` to the minitest args to skip.
- After any palette change, run `./scripts/build` and commit the regenerated artifacts — reviewers expect them.
