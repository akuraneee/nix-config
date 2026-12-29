{ config, pkgs, ... }:

{
  hardware.graphics.enable = true;

  # Networking and VPN
  networking.networkmanager.enable = true;
  services.mullvad-vpn.enable = true;

  # Time zone, system locale, and keyboard layouts
  time.timeZone = "Europe/Minsk";
  i18n.defaultLocale = "en_US.UTF-8";
  services.xserver.xkb.layout = "us, ru";

  # GNOME desktop and GDM login screen
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  programs.niri.enable = true;

  # Keep declarative MIME defaults below Nautilus's writable user overrides.
  environment.etc."xdg/mimeapps.list".source =
    config.home-manager.users.akurane.xdg.configFile."mimeapps.list".source;

  services.blueman.enable = true;
  services.power-profiles-daemon.enable = true;
  security.pam.services.hyprlock-password = { };

  fonts.packages = with pkgs; [
    adwaita-fonts
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
  ];

  systemd.user.services.niri-polkit-agent = {
    description = "Polkit authentication agent for Niri";
    wantedBy = [ "niri.service" ];
    after = [ "niri.service" ];
    partOf = [ "niri.service" ];
    serviceConfig.ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
  };

  # PipeWire audio with PulseAudio compatibility and support for 32-bit ALSA apps.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Printing with CUPS
  services.printing.enable = true;

  # Local user and shell
  programs.fish.enable = true;
  programs.steam.enable = true;
  users.users.akurane = {
    isNormalUser = true;
    description = "akurane";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
    packages = with pkgs; [ ];
  };

  # Allow unfree packages and enable Nix flakes.
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Git module enabling
  programs.git.enable = true;

  # Flatpak enable
  services.flatpak.enable = true;
  
  # Nix develop
  programs.direnv = {
  enable = true;
  nix-direnv.enable = true;
  enableFishIntegration = true;
};
  # ssh
  services.openssh = {
    enable = true;
    openFirewall = true;
  };
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
}
