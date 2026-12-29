{ config, lib, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Niri locks the session before suspending on lid close.
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  systemd.sleep.settings.Sleep.MemorySleepMode = "deep";

  networking.hostName = "laptop";
  services.displayManager.defaultSession = "niri";
  system.stateVersion = "26.05";

  programs.gpu-screen-recorder.enable = true;
  programs.gpu-screen-recorder.ui.enable = true;

  boot.supportedFilesystems = [ "btrfs" ];

  boot.loader.systemd-boot.consoleMode = "max";
  boot.initrd.kernelModules = [ "i915" ];
  boot.kernelParams = [ "video=eDP-1:1920x1080@60" ];

  # Unlock the encrypted swap partition before systemd activates swap.
  boot.initrd.luks.devices."luks-2ea244b1-e674-4782-944f-3665e20349ea".device =
    "/dev/disk/by-uuid/2ea244b1-e674-4782-944f-3665e20349ea";

  assertions = [
    {
      assertion = ((config.fileSystems."/" or { }).fsType or null) == "btrfs";
      message = "The laptop profile requires a Btrfs root filesystem.";
    }
    {
      assertion = lib.any (name: config.fileSystems."/".device == "/dev/mapper/${name}")
        (builtins.attrNames config.boot.initrd.luks.devices);
      message = "Configure the laptop's LUKS2 root device in hosts/laptop/hardware-configuration.nix.";
    }
  ];

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # The Pascal-based MX150 uses NVIDIA's proprietary 580 driver.
    open = false;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    modesetting.enable = true;
    nvidiaSettings = true;

    prime = {
      intelBusId = lib.mkDefault "PCI:0:2:0";
      nvidiaBusId = lib.mkDefault "PCI:1:0:0";
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
    };
  };
}
