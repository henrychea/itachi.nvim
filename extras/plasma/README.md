# Itachi for KDE Plasma 6

Dark and light KDE Plasma 6 global themes generated from the itachi.nvim palette.

Each Itachi global theme applies:

| Component | Itachi Dark | Itachi Light |
|---|---|---|
| Colors | Itachi Dark | Itachi Light |
| Application style | Breeze, tinted by the color scheme | Breeze, tinted by the color scheme |
| Plasma style | Itachi-Dark | Itachi-Light |
| Icons | Tela-manjaro | Tela-manjaro |
| Cursor | WhiteSur-cursors | WhiteSur-cursors |
| Window decoration | Breeze | Breeze |
| Splash screen | archsimpleblue | archsimpleblue |
| Wallpaper | Itachi Susano | Itachi Susano |
| GTK 3/4 | Itachi-Dark | Itachi-Light |

## Contents

| Pack path | Installed to |
|---|---|
| `color-schemes/Itachi*.colors` | `~/.local/share/color-schemes/` |
| `desktoptheme/Itachi-*` | `~/.local/share/plasma/desktoptheme/` |
| `look-and-feel/org.itachi.*.desktop` | `~/.local/share/plasma/look-and-feel/` |
| `wallpapers/Itachi-Susano` | `~/.local/share/wallpapers/` |
| `systemd/itachi-gtk-sync.*` | `~/.config/systemd/user/` |

## Install

```bash
sh install.sh
```

This installs the `itachi-kde-theme` helper to `~/.local/bin/` and enables the
GTK sync path unit.

## Switch

```bash
itachi-kde-theme dark      # apply the Itachi Dark global theme
itachi-kde-theme light     # apply the Itachi Light global theme
itachi-kde-theme toggle    # switch to the other Itachi theme
itachi-kde-theme status    # show the current global theme and auto state
itachi-kde-theme sync-gtk  # match GTK 3/4 to the current global theme
```

The same themes are selectable in System Settings → Colors & Themes → Global
Theme as **Itachi Dark** and **Itachi Light**.

## GTK sync

KDE global themes do not change the GTK theme name. The pack adds a systemd user
path unit that watches `~/.config/kdeglobals`. When the global theme changes, it
runs `itachi-kde-theme sync-gtk` and updates `~/.config/gtk-3.0/settings.ini`
and `~/.config/gtk-4.0/settings.ini` with the matching Itachi GTK theme, the
Tela-manjaro icon theme, and the WhiteSur-cursors cursor theme.

If systemd user services are not available, run `itachi-kde-theme sync-gtk`
after changing the global theme.

## Automatic day/night switching

```bash
itachi-kde-theme auto
```

This registers both themes with KDE's Global Theme Auto-Switcher (Plasma 6.5+)
and enables automatic switching. KDE picks the light theme during daylight and
the dark theme at night, using the day/night schedule configured for Night
Light. The GTK sync path unit follows these changes.

Manual `dark` or `light` selections disable automatic switching; run `auto`
again to re-enable it. `itachi-kde-theme auto-off` disables it without changing
the current theme.

## Notes

- KDE has no separate Itachi widget style. The global theme uses Breeze; the
  Itachi color scheme supplies the application colors.
- The pack expects `Tela-manjaro`, `WhiteSur-cursors`, and `archsimpleblue` to
  be installed. KDE falls back if one is missing.
- The Itachi Susano wallpaper is installed as a Plasma wallpaper package and is
  applied by the installer and by the switch helper.
- Fonts are intentionally left untouched.
- Terminals are separate: install the Konsole scheme from `extras/konsole/` and
  select it in the Konsole profile settings.

## Uninstall

```bash
sh install.sh --uninstall
```
