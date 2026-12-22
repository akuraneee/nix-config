{ config, pkgs, inputs, ... }:

{
  imports = [ ../../hardware-configuration.nix ];

  home-manager.users.akurane = import ./home.nix;

  networking.hostName = "nixos";
  system.stateVersion = "26.05";

  networking.firewall.interfaces.enp4s0.allowedTCPPorts = [ 54817 ];
  programs.appimage.package = pkgs.appimage-run.override {
    extraPkgs = pkgs: with pkgs; [
      webkitgtk_4_1
      gtk3
      libsoup_3
    ];
  };

  environment.systemPackages = with pkgs; [
    tmux
    btop
    nodejs
    normcap
    grim
    cinny-desktop
    inputs.horizon.packages.${pkgs.stdenv.hostPlatform.system}.default
    reaper
    vital
    tailscale
    # Work around the Obsidian startup regression in NixOS/nixpkgs#594743.
    (obsidian.override { electron = electron_43; })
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

  hardware.i2c.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];

  programs.niri.enable = true;
  services.displayManager.defaultSession = "niri";

  # Keep declarative MIME defaults below Nautilus's writable user overrides.
  environment.etc."xdg/mimeapps.list".source =
    config.home-manager.users.akurane.xdg.configFile."mimeapps.list".source;
  services.blueman.enable = true;
  services.power-profiles-daemon.enable = true;
  security.pam.services.hyprlock-password = { };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
  ];

  systemd.user.services.niri-polkit-agent = {
    description = "Polkit authentication agent for Niri";
    wantedBy = [ "niri.service" ];
    after = [ "niri.service" ];
    partOf = [ "niri.service" ];
    serviceConfig.ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
  };

  programs.steam.enable = true;
  programs.nix-ld.enable = true;
  programs.gpu-screen-recorder.enable = true;
  programs.gpu-screen-recorder.ui.enable = true;

  hardware.nvidia = {
    open = false;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    modesetting.enable = true;
    nvidiaSettings = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
  };
  services.printing = {
  enable = true;
  drivers = with pkgs; [
    epson-202101w
  ];
};
}
