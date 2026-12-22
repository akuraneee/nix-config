{ pkgs, inputs, hostName }:

let
  common = with pkgs; [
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

    # Commands used by the shared Stow dotfiles.
    normcap
    grim
    xwayland-satellite
    waybar
    swaynotificationcenter
    awww
    hyprlock
    hypridle
    fuzzel
    copyq
    wl-clipboard
    pavucontrol
    playerctl
    brightnessctl
    libnotify
    psmisc
    nautilus
    qadwaitadecorations
    qgnomeplatform
    waypaper
    ddcutil
    networkmanagerapplet
  ];

  perHost = with pkgs; {
    nixos = [
      tmux
      btop
      nodejs
      cinny-desktop
      inputs.horizon.packages.${pkgs.stdenv.hostPlatform.system}.default
      reaper
      vital
      tailscale
      # Work around the Obsidian startup regression in NixOS/nixpkgs#594743.
      (obsidian.override { electron = electron_43; })
      feishin
      obs-studio
      upscayl
      protonup-qt
      transmission_4-gtk
      eden
      android-tools
      osu-lazer-bin
      vitetris
      krita
    ];
    laptop = [
      appimage-run
      obsidian
      opencode-desktop
    ];
  };
in
common ++ perHost.${hostName}
