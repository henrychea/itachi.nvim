#!/bin/sh
set -eu

src=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
data=${XDG_DATA_HOME:-$HOME/.local/share}
config=${XDG_CONFIG_HOME:-$HOME/.config}
bin=${XDG_BIN_HOME:-$HOME/.local/bin}
plasma=$data/plasma
wallpapers=$data/wallpapers
units=$config/systemd/user

systemd_user_home() {
  systemctl --user show-environment 2>/dev/null | sed -n 's/^HOME=//p'
}

usage() {
  cat <<'EOF'
Usage: sh install.sh [--uninstall]

Install the Itachi KDE Plasma 6 theme pack into the XDG data directories.
EOF
}

case ${1:-} in
  "") ;;
  --uninstall) uninstall=1 ;;
  -h|--help)
    usage
    exit 0
    ;;
  *)
    usage >&2
    exit 2
    ;;
esac

if [ "${uninstall:-0}" = 1 ]; then
  if command -v systemctl >/dev/null 2>&1 && [ "$(systemd_user_home)" = "$HOME" ]; then
    systemctl --user disable --now itachi-gtk-sync.path 2>/dev/null || true
  fi
  rm -rf "$plasma/look-and-feel/org.itachi.dark.desktop"
  rm -rf "$plasma/look-and-feel/org.itachi.light.desktop"
  rm -rf "$plasma/desktoptheme/Itachi-Dark"
  rm -rf "$plasma/desktoptheme/Itachi-Light"
  rm -rf "$wallpapers/Itachi-Susano"
  rm -f "$data/color-schemes/ItachiDark.colors"
  rm -f "$data/color-schemes/ItachiLight.colors"
  rm -f "$units/itachi-gtk-sync.path"
  rm -f "$units/itachi-gtk-sync.service"
  rm -f "$bin/itachi-kde-theme"
  if command -v systemctl >/dev/null 2>&1 && [ "$(systemd_user_home)" = "$HOME" ]; then
    systemctl --user daemon-reload 2>/dev/null || true
  fi
  echo "Removed the Itachi KDE theme pack."
  exit 0
fi

install -d "$data/color-schemes" "$plasma/desktoptheme" "$plasma/look-and-feel" "$wallpapers" "$bin" "$units"

install -m 644 "$src/color-schemes/ItachiDark.colors" "$data/color-schemes/ItachiDark.colors"
install -m 644 "$src/color-schemes/ItachiLight.colors" "$data/color-schemes/ItachiLight.colors"

for theme in Itachi-Dark Itachi-Light; do
  rm -rf "$plasma/desktoptheme/$theme"
  cp -R "$src/desktoptheme/$theme" "$plasma/desktoptheme/$theme"
done

for theme in org.itachi.dark.desktop org.itachi.light.desktop; do
  rm -rf "$plasma/look-and-feel/$theme"
  cp -R "$src/look-and-feel/$theme" "$plasma/look-and-feel/$theme"
done

rm -rf "$wallpapers/Itachi-Susano"
cp -R "$src/wallpapers/Itachi-Susano" "$wallpapers/Itachi-Susano"

install -m 644 "$src/systemd/itachi-gtk-sync.path" "$units/itachi-gtk-sync.path"
install -m 644 "$src/systemd/itachi-gtk-sync.service" "$units/itachi-gtk-sync.service"
install -m 755 "$src/itachi-kde-theme" "$bin/itachi-kde-theme"

if command -v systemctl >/dev/null 2>&1 && [ "$(systemd_user_home)" = "$HOME" ]; then
  systemctl --user daemon-reload || true
  if systemctl --user enable --now itachi-gtk-sync.path; then
    echo "GTK sync enabled."
  else
    echo "Could not enable GTK sync; run '$bin/itachi-kde-theme sync-gtk' manually." >&2
  fi
else
  echo "Skipped GTK sync service: systemd user manager HOME does not match $HOME." >&2
  echo "Enable it manually after install: systemctl --user enable --now itachi-gtk-sync.path" >&2
fi

"$bin/itachi-kde-theme" sync-gtk 2>/dev/null || true

if command -v plasma-apply-wallpaperimage >/dev/null 2>&1 && [ "$(systemd_user_home)" = "$HOME" ]; then
  plasma-apply-wallpaperimage "$wallpapers/Itachi-Susano" >/dev/null 2>&1 || true
fi

echo "Installed the Itachi KDE theme pack."
echo "  dark:   $bin/itachi-kde-theme dark"
echo "  light:  $bin/itachi-kde-theme light"
echo "  auto:   $bin/itachi-kde-theme auto"
