{ pkgs, ... }:

{
  home.packages = with pkgs.gnomeExtensions; [
    clipboard-indicator
    appindicator
    ddc-brightness-controller
    caffeine
  ];

  dconf.settings."org/gnome/shell" = {
    disable-user-extensions = false;
    disabled-extensions = [ "display-brightness-ddcutil@themightydeity.github.com" ];

    enabled-extensions = [
      pkgs.gnomeExtensions.appindicator.extensionUuid
      pkgs.gnomeExtensions.clipboard-indicator.extensionUuid
      pkgs.gnomeExtensions.ddc-brightness-controller.extensionUuid
      pkgs.gnomeExtensions.caffeine.extensionUuid
    ];
  };
}
