# Itachi.nvim

A dark Neovim colorscheme inspired by Itachi Uchiha from Naruto. Built with a
black and crimson palette, warm ash neutrals, and pale orange selection accents
for long coding sessions.

**Website:** https://henrychea.github.io/itachi.nvim/ — live preview of every app mockup in dark and light.

## Features

- Dark-only v1 palette optimized for readability
- TokyoNight-style architecture with `setup()` overrides
- Treesitter and LSP semantic token support
- Broad built-in plugin highlight coverage
- Lualine theme
- Generated palette docs and 40+ terminal/tool extras

## Installation

```lua
{
  "henrychea/itachi.nvim",
  lazy = false,
  priority = 1000,
  opts = {},
}
```

## Usage

```lua
vim.cmd("colorscheme itachi")
```

## Screenshots

![Itachi.nvim screenshot 1](./screenshots/SCR-20260522-tzji.png)

![Itachi.nvim screenshot 2](./screenshots/SCR-20260522-tzkr.png)

## Configuration

Set configuration **before** loading the colorscheme.

`lua/itachi/colors/dark.lua` is the source of truth for the palette.

```lua
require("itachi").setup({
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
    sidebars = "dark",
    floats = "dark",
  },
  on_colors = function(colors)
    -- override colors
  end,
  on_highlights = function(highlights, colors)
    -- override highlights
  end,
})
```

## Lualine

```lua
require("lualine").setup({
  options = {
    theme = "itachi",
  },
})
```

## Extras

Terminal and tool extras are auto-generated from the palette. Regenerate them with:

```bash
./scripts/build
```

Generated extras include: Kitty, Alacritty, WezTerm, tmux, fzf, Ghostty, iTerm2,
Xresources, Fish, btop, lazygit, delta, eza, foot, gitui, PrismJS, Discord,
Slack, Yazi, Helix, Hyprland, Vim, Orca, Codex CLI, and 20+ more.

Orca themes are generated as a data plugin under `extras/orca/`. Install it with
`orca plugin install extras/orca` and pick Itachi Dark or Light under
Settings → Appearance. Codex CLI reads the Sublime `.tmTheme` files from
`extras/codex/`; copy them into `$CODEX_HOME/themes/` and set
`theme = "itachi_dark"` in the `[tui]` table of `config.toml`.

GTK 3/4 themes and the KDE Plasma 6 theme pack are generated as directory
trees under `extras/gtk/` and `extras/plasma/`. Install the GTK themes to
`~/.local/share/themes/`. Install the Plasma pack with
`sh extras/plasma/install.sh`; it adds dark/light color schemes, Plasma styles,
global themes, GTK 3/4 sync, and the Itachi Susano wallpaper, plus an
`itachi-kde-theme` helper for switching or enabling automatic day/night
switching. See `extras/plasma/README.md`.

## VS Code

The installable VS Code theme extension lives in `vsix/`.

Run `./scripts/build` to regenerate the package assets, then follow
`vsix/README.md` to package and install the `.vsix`.

## Palette

Generate palette docs with:

```bash
./scripts/palette
```

See `docs/palette.md` for the generated markdown palette table and `docs/palette.json` for the machine-readable version.

## Release

- Version: `1.0.0`
- Repository: `https://github.com/henrychea/itachi.nvim`
- License: MIT

## License

MIT
