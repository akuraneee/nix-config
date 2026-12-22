{ config, pkgs, ... }:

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

  hardware.i2c.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];

  services.displayManager.defaultSession = "niri";

  # Keep declarative MIME defaults below Nautilus's writable user overrides.
  environment.etc."xdg/mimeapps.list".source =
    config.home-manager.users.akurane.xdg.configFile."mimeapps.list".source;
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
