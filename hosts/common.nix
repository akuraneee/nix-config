{ pkgs, ... }:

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

  # GNOME provides these portal units. Start them with the graphical session.
  systemd.user.services = {
    xdg-desktop-portal.wantedBy = [ "graphical-session.target" ];
    xdg-desktop-portal-gnome.wantedBy = [ "graphical-session.target" ];
    xdg-desktop-portal-gtk.wantedBy = [ "graphical-session.target" ];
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

  # Steam runtime integration

  # Local user and shell
  programs.fish.enable = true;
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
  networking.firewall.interfaces.enp4s0.allowedTCPPorts = [ 54817 ];
  programs.appimage = {
    enable = true;
    binfmt = true;

    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: with pkgs; [
        webkitgtk_4_1
        gtk3
        libsoup_3
      ];
    };
  };
}

