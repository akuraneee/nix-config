#!/usr/bin/env bash
set -euo pipefail

for dependency in dconf dconf2nix nix-instantiate nix git flock; do
  if ! command -v "$dependency" >/dev/null; then
    printf 'Command not found: %s\n' "$dependency" >&2
    exit 1
  fi
done

dump=$(dconf dump /org/gnome/)
if [[ -z "$dump" ]]; then
  printf 'No dconf settings found under /org/gnome/. Run as your GNOME user.\n' >&2
  exit 1
fi

# Export only opted-in preferences, not GNOME or application runtime state.
# Wallpaper and world clocks stay local; extensions.nix manages enabled extensions.
preferences=$(printf '%s\n' "$dump" |
  awk '
    BEGIN {
      keys["desktop/input-sources"] = "sources|xkb-options|per-window"
      keys["desktop/interface"] = "accent-color|color-scheme|gtk-theme"
      keys["desktop/notifications"] = "show-banners|show-in-lock-screen"
      keys["desktop/screensaver"] = "lock-enabled|lock-delay"
      keys["epiphany"] = "ask-for-default"
      keys["login-screen"] = "enable-smartcard-authentication|enable-switchable-authentication"
      keys["nautilus/compression"] = "default-compression-format"
      keys["settings-daemon/plugins/color"] = "night-light-(enabled|schedule-automatic|schedule-from|schedule-to|temperature)"
      keys["shell"] = "favorite-apps"
      keys["shell/extensions/caffeine"] = "cli-toggle|indicator-position-max|user-enabled"
      keys["shell/extensions/clipboard-indicator"] = "toggle-menu"
      keys["shell/extensions/ddcbrightness"] = "brightness-down|brightness-up|link-displays"
    }

    /^\[/ {
      header = $0
      section = substr($0, 2, length($0) - 2)
      printed = 0
      next
    }

    !/^[a-z0-9][a-z0-9-]*=/ { next }
    section ~ /^desktop\/app-folders(\/folders\/[^/]+)?$/ ||
    section ~ /^desktop\/peripherals\/(mouse|touchpad)$/ ||
    section ~ /^desktop\/search-providers$/ ||
    section ~ /^desktop\/wm\/(keybindings|preferences)$/ ||
    section ~ /^settings-daemon\/plugins\/media-keys(\/custom-keybindings\/[^/]+)?$/ ||
    section ~ /^shell\/(app-switcher|keybindings)$/ ||
    (section in keys && $0 ~ ("^(" keys[section] ")=")) {
      if (!printed++) {
        if (wrote_section++) print ""
        print header
      }
      print
    }
  ')

if [[ -z "$preferences" ]]; then
  printf 'No opted-in GNOME preferences found.\n' >&2
  exit 1
fi

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
cd -- "$repo"
settings=home/gnome/settings.nix
git ls-files --error-unmatch -- "$settings" >/dev/null

# Serialize exports and stage replacements on the destination filesystem.
exec {lock_fd}<"${settings%/*}"
flock --exclusive "$lock_fd"
work=$(mktemp -d -- "${settings%/*}/.dump-gnome.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT

candidate=$work/settings.nix
printf '%s\n' "$preferences" | dconf2nix --root org/gnome/ > "$candidate"
nix-instantiate --parse "$candidate" >/dev/null

if cmp -s -- "$settings" "$candidate"; then
  printf 'GNOME settings are already up to date.\n'
  exit 0
fi

# Validate the candidate against the current working tree using the same
# Git-tracked file set as the regular flake.
git ls-files -z > "$work/tracked"
mkdir -- "$work/flake"
while IFS= read -r -d '' file; do
  if [[ -f "$file" || -L "$file" ]]; then
    cp -P --parents -- "$file" "$work/flake"
  fi
done < "$work/tracked"
cp -- "$candidate" "$work/flake/$settings"

printf 'Evaluating both NixOS configurations with the new GNOME settings...\n'
nix eval --no-update-lock-file --raw \
  "path:$repo/$work/flake#nixosConfigurations" \
  --apply 'hosts: builtins.concatStringsSep "\n" (builtins.map (host: host.config.system.build.toplevel.drvPath) (builtins.attrValues hosts))' >/dev/null

cp -p -- "$settings" "$work/settings.nix.old"
chmod --reference="$settings" -- "$candidate"
mv -fT -- "$work/settings.nix.old" "$settings.old"
mv -fT -- "$candidate" "$settings"
printf 'Updated %s. Previous version saved to %s.old.\n' "$settings" "$settings"
