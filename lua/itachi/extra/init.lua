local Util = require("itachi.util")

local M = {}

--- An extra normally writes one file per style. `tree = true` marks extras that
--- return a table of `{ [relative_path] = contents }` instead, for themes that
--- need a directory layout.
--- @type table<string, {ext:string, url:string, label:string, subdir?: string, sep?:string, tree?:boolean}>
M.extras = {
  aerc             = { ext = "ini", url = "https://git.sr.ht/~rjarry/aerc/", label = "Aerc" },
  alacritty        = { ext = "toml", url = "https://github.com/alacritty/alacritty", label = "Alacritty" },
  btop             = { ext = "theme", url = "https://github.com/aristocratos/btop", label = "Btop++" },
  claude_code      = { ext = "json", url = "https://code.claude.com/docs", label = "Claude Code" },
  codex            = { ext = "tmTheme", url = "https://github.com/openai/codex", label = "Codex CLI" },
  delta            = { ext = "gitconfig", url = "https://github.com/dandavison/delta", label = "Delta" },
  discord          = { ext = "css", url = "https://betterdiscord.app/", label = "(Better-)Discord" },
  dunst            = { ext = "dunstrc", url = "https://dunst-project.org/", label = "Dunst" },
  eza              = { ext = "yml", url = "https://eza.rocks", label = "eza" },
  fish             = { ext = "fish", url = "https://fishshell.com/docs/current/index.html", label = "Fish" },
  fish_themes      = { ext = "theme", url = "https://fishshell.com/docs/current/interactive.html#syntax-highlighting", label = "Fish Themes" },
  foot             = { ext = "ini", url = "https://codeberg.org/dnkl/foot", label = "Foot" },
  fuzzel           = { ext = "ini", url = "https://codeberg.org/dnkl/fuzzel", label = "Fuzzel" },
  fzf              = { ext = "sh", url = "https://github.com/junegunn/fzf", label = "Fzf" },
  gemini_cli       = { ext = "json", url = "https://github.com/google-gemini/gemini-cli", label = "Gemini CLI" },
  ghostty          = { ext = "", url = "https://github.com/ghostty-org/ghostty", label = "Ghostty" },
  gitui            = { ext = "ron", url = "https://github.com/extrawurst/gitui", label = "GitUI" },
  gnome_terminal   = { ext = "dconf", url = "https://gitlab.gnome.org/GNOME/gnome-terminal", label = "GNOME Terminal" },
  gtk              = { ext = "css", url = "https://www.gtk.org/", label = "GTK 3/4", tree = true },
  helix            = { ext = "toml", url = "https://helix-editor.com/", label = "Helix" },
  hyprland         = { ext = "conf", url = "https://wiki.hyprland.org/Configuring/Variables/", label = "Hyprland" },
  iterm            = { ext = "itermcolors", url = "https://iterm2.com/", label = "iTerm" },
  kitty            = { ext = "conf", url = "https://sw.kovidgoyal.net/kitty/conf.html", label = "Kitty" },
  konsole          = { ext = "colorscheme", url = "https://konsole.kde.org/", label = "Konsole" },
  lazygit          = { ext = "yml", url = "https://github.com/jesseduffield/lazygit", label = "Lazygit" },
  lua              = { ext = "lua", url = "https://www.lua.org", label = "Lua Table for testing" },
  opencode         = { ext = "json", url = "https://github.com/sst/opencode", label = "opencode" },
  omp              = { ext = "json", url = "https://ohmyposh.dev/docs", label = "Oh My Posh" },
  orca             = { ext = "json", url = "https://github.com/stablyai/orca", label = "Orca", tree = true },
  pi               = { ext = "json", url = "https://github.com/badlogic/pi-mono", label = "pi" },
  plasma           = { ext = "colors", url = "https://kde.org/plasma-desktop/", label = "KDE Plasma 6", tree = true },
  prism            = { ext = "js", url = "https://prismjs.com", label = "Prism" },
  process_compose  = { ext = "yaml", url = "https://f1bonacc1.github.io/process-compose/", label = "process-compose" },
  qterminal        = { ext = "colorscheme", url = "https://github.com/lxqt/qterminal", label = "QTerminal" },
  slack            = { ext = "txt", url = "https://slack.com", label = "Slack" },
  sublime          = { ext = "tmTheme", url = "https://www.sublimetext.com/docs/themes", label = "Sublime Text" },
  spotify_player   = { ext = "toml", url = "https://github.com/aome510/spotify-player", label = "Spotify Player" },
  tailwindv4       = { ext = "css", url = "https://tailwindcss.com", label = "Tailwind CSS (v4)" },
  tmux             = { ext = "tmux", url = "https://github.com/tmux/tmux/wiki", label = "Tmux", smart = true },
  vim              = { ext = "vim", url = "https://vimhelp.org/", label = "Vim", subdir = "colors", sep = "-" },
  vimium           = { ext = "css", url = "https://vimium.github.io/", label = "Vimium" },
  vivaldi          = { ext = "json", url = "https://vivaldi.com", label = "Vivaldi" },
  wezterm          = { ext = "toml", url = "https://wezfurlong.org/wezterm/config/files.html", label = "WezTerm" },
  windows_terminal = { ext = "json", url = "https://aka.ms/terminal-documentation", label = "Windows Terminal" },
  xfceterm         = { ext = "theme", url = "https://docs.xfce.org/apps/terminal/advanced", label = "Xfce Terminal" },
  xresources       = { ext = "Xresources", url = "https://wiki.archlinux.org/title/X_resources", label = "Xresources" },
  yazi             = { ext = "toml", url = "https://github.com/sxyazi/yazi", label = "Yazi" },
  zathura          = { ext = "zathurarc", url = "https://pwmt.org/projects/zathura/", label = "Zathura" },
  zellij           = { ext = "kdl", url = "https://zellij.dev/", label = "Zellij" },
}

function M.generate(style)
  local itachi = require("itachi.theme")
  vim.o.background = style == "light" and "light" or "dark"

  local colors, groups, opts = itachi.setup({ style = style, auto = false, plugins = { all = true } })
  colors["_upstream_url"] = "https://raw.githubusercontent.com/henrychea/itachi.nvim/main/extras/"
  colors["_repo_url"] = "https://github.com/henrychea/itachi.nvim"
  colors["_style_name"] = style == "light" and "Itachi Light" or "Itachi Dark"
  colors["_name"] = style == "light" and "itachi_light" or "itachi_dark"
  colors["_style"] = style

  local names = vim.tbl_keys(M.extras)
  table.sort(names)

  for _, extra in ipairs(names) do
    local info = M.extras[extra]
    if info.smart and style == "light" then
      goto continue
    end
    local plugin = require("itachi.extra." .. extra)
    local content
    if plugin.generate then
      local ok, ret = pcall(plugin.generate, colors, groups, opts)
      if ok then
        content = ret
      else
        -- Fallback to just colors if the generate function fails with groups/opts
        content = plugin.generate(colors)
      end
    end

    if info.tree then
      local files = content or {}
      local paths = vim.tbl_keys(files)
      table.sort(paths)
      for _, rel in ipairs(paths) do
        local fname = extra .. "/" .. rel
        print("[write] " .. fname)
        Util.write("extras/" .. fname, files[rel])
      end
    else
      local fname = extra
        .. (info.subdir and "/" .. info.subdir .. "/" or "")
        .. "/itachi"
        .. (info.smart and "" or (info.sep or "_") .. style)
        .. "."
        .. info.ext
      fname = string.gsub(fname, "%.$", "")
      print("[write] " .. fname)
      Util.write("extras/" .. fname, content)
    end
    ::continue::
  end
end

function M.setup()
  M.generate("dark")
  M.generate("light")
end

M.setup()

return M
