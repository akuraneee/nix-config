{ pkgs, inputs }:

with pkgs; [
  neovim
  wget
  gearlever
  ghostty
  stow
  mullvad-vpn
  curl
  telegram-desktop
  fastfetch
  bubblewrap
  codex
  opencode
  dconf2nix
  inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
  prismlauncher
  zed-editor
  zip
  unzip
  adw-gtk3
  fzf
  vesktop
  ffmpeg
  uv
  python3
  gcc
  clang-tools
  rustc
  cargo
  planify
  rsync
  localsend
]
