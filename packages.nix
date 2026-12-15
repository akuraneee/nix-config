{ pkgs, inputs }:

let
  common = with pkgs; [
    neovim
    wget
    btop
    gearlever
    ghostty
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
    # Work around the Obsidian startup regression in NixOS/nixpkgs#594743.
    (obsidian.override { electron = electron_43; })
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
    rustup
    clang-tools
    planify
    rsync
    localsend
    nodejs
    cinny-desktop
    inputs.horizon.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  pc = with pkgs; [
      ddcutil
      feishin
      obs-studio
      upscayl
      protonup-qt
      transmission_4-gtk
      eden
      android-tools
      osu-lazer-bin
      krita
  ];
in
common ++ pc
