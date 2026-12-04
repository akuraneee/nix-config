{ pkgs, inputs }:

let
  common = with pkgs; [
    neovim
    wget
    gearlever
    appimage-run
    ghostty
    mullvad-vpn
    curl
    telegram-desktop
    fastfetch
    codex
    opencode
    opencode-desktop
    bubblewrap
    dconf2nix
    inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
    prismlauncher
    obsidian
    zed-editor
    zip
    unzip
    adw-gtk3
    fzf
    vesktop
    ffmpeg
    uv
    python3
    rustc
    cargo
    gcc
    clang-tools
    planify
    rsync
    localsend
  ];

  pc = with pkgs; [
      ddcutil
      feishin
      obs-studio
      upscayl
      protonup-qt
      gpu-screen-recorder-ui
      transmission_4-gtk
      eden
      android-tools
      osu-lazer-bin
      krita
      intiface-central
  ];
in
common ++ pc
