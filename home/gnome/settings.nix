# Generated via dconf2nix: https://github.com/gvolpe/dconf2nix
{ lib, ... }:

with lib.hm.gvariant;

{
  dconf.settings = {
    "org/gnome/desktop/app-folders" = {
      folder-children = [ "System" "YaST" "Pardus" "de1a2eb7-795f-4f76-a061-50fd16e4d439" "0e280162-f486-4916-944c-b034d7fb944b" ];
    };

    "org/gnome/desktop/app-folders/folders/0e280162-f486-4916-944c-b034d7fb944b" = {
      apps = [ "Disco Elysium.desktop" "Deadlock.desktop" "THE FINALS.desktop" "Hollow Knight.desktop" "Celeste.desktop" ];
      name = "Games";
    };

    "org/gnome/desktop/app-folders/folders/Pardus" = {
      categories = [ "X-Pardus-Apps" ];
      name = "X-Pardus-Apps.directory";
      translate = true;
    };

    "org/gnome/desktop/app-folders/folders/System" = {
      apps = [ "org.gnome.baobab.desktop" "org.gnome.DiskUtility.desktop" "org.gnome.Logs.desktop" "org.gnome.SystemMonitor.desktop" ];
      name = "X-GNOME-Shell-System.directory";
      translate = true;
    };

    "org/gnome/desktop/app-folders/folders/YaST" = {
      categories = [ "X-SuSE-YaST" ];
      name = "suse-yast.directory";
      translate = true;
    };

    "org/gnome/desktop/app-folders/folders/de1a2eb7-795f-4f76-a061-50fd16e4d439" = {
      apps = [ "vim.desktop" "nvim.desktop" "it.mijorus.gearlever.desktop" "cups.desktop" "org.gnome.Yelp.desktop" "org.gnome.Showtime.desktop" "firefox.desktop" "org.gnome.Snapshot.desktop" "org.gnome.Characters.desktop" "org.gnome.Console.desktop" "org.gnome.Tour.desktop" "org.gnome.Contacts.desktop" "org.gnome.Calculator.desktop" "org.gnome.Weather.desktop" "org.gnome.clocks.desktop" "org.gnome.Maps.desktop" "org.gnome.Extensions.desktop" "org.gnome.SimpleScan.desktop" "org.gnome.Settings.desktop" "org.gnome.seahorse.Application.desktop" "org.gnome.font-viewer.desktop" "org.gnome.Loupe.desktop" "org.gnome.Decibels.desktop" "org.gnome.Connections.desktop" "org.gnome.Papers.desktop" "org.gnome.Epiphany.desktop" "org.gnome.Calendar.desktop" "org.gnome.Music.desktop" "org.gnome.TextEditor.desktop" "nvidia-settings.desktop" "org.gnome.Software.desktop" "net.davidotek.pupgui2.desktop" "upscayl.desktop" "horizon-launcher.desktop" "nixos-manual.desktop" "com.mattjakeman.ExtensionManager.desktop" "LocalSend.desktop" "gpu-screen-recorder.desktop" "Aimtastic.desktop" "Dragon's Dogma 2.desktop" "Overwatch.desktop" "btop.desktop" "horizon.desktop" "Grand Theft Auto IV.desktop" ];
      name = "trash";
      translate = false;
    };

    "org/gnome/desktop/input-sources" = {
      sources = [ (mkTuple [ "xkb" "us" ]) (mkTuple [ "xkb" "ru" ]) ];
      xkb-options = [ "grp:caps_toggle" ];
    };

    "org/gnome/desktop/interface" = {
      accent-color = "slate";
      color-scheme = "prefer-dark";
      gtk-theme = "adw-gtk3-dark";
    };

    "org/gnome/desktop/notifications" = {
      show-banners = true;
    };

    "org/gnome/desktop/peripherals/mouse" = {
      accel-profile = "flat";
      speed = -0.7;
    };

    "org/gnome/desktop/peripherals/touchpad" = {
      two-finger-scrolling-enabled = true;
    };

    "org/gnome/desktop/search-providers" = {
      sort-order = [ "org.gnome.Settings.desktop" "org.gnome.Contacts.desktop" "org.gnome.Nautilus.desktop" ];
    };

    "org/gnome/desktop/wm/keybindings" = {
      close = [ "<Super>q" ];
      minimize = [ "<Super>z" ];
      switch-to-workspace-1 = [];
      switch-to-workspace-last = [];
      switch-to-workspace-left = [ "<Super>h" ];
      switch-to-workspace-right = [ "<Super>l" ];
      toggle-fullscreen = [ "<Super>f" ];
    };

    "org/gnome/desktop/wm/preferences" = {
      resize-with-right-button = true;
    };

    "org/gnome/epiphany" = {
      ask-for-default = false;
    };

    "org/gnome/login-screen" = {
      enable-smartcard-authentication = false;
      enable-switchable-authentication = false;
    };

    "org/gnome/nautilus/compression" = {
      default-compression-format = "tar.xz";
    };

    "org/gnome/settings-daemon/plugins/color" = {
      night-light-schedule-automatic = false;
    };

    "org/gnome/settings-daemon/plugins/media-keys" = {
      custom-keybindings = [ "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/" "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/" "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/" "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3/" "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom4/" ];
      mic-mute = [ "Pause" ];
      play = [ "AudioPlay" ];
      screensaver = [ "<Shift><Super>l" ];
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
      binding = "<Super>w";
      command = "helium";
      name = "helum";
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1" = {
      binding = "<Super>Return";
      command = "ghostty";
      name = "ghostty";
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2" = {
      binding = "<Super>e";
      command = "nautilus";
      name = "nautilus";
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3" = {
      binding = "<Super>End";
      command = "mullvad connect";
      name = "mullvad connect";
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom4" = {
      binding = "<Super>Home";
      command = "mullvad disconnect";
      name = "mullvad disconnect";
    };

    "org/gnome/shell" = {
      favorite-apps = [ "helium.desktop" "com.mitchellh.ghostty.desktop" "org.gnome.Nautilus.desktop" "org.telegram.desktop.desktop" "md.obsidian.Obsidian.desktop" "feishin.desktop" "mullvad-vpn.desktop" "dev.zed.Zed.desktop" ];
    };

    "org/gnome/shell/app-switcher" = {
      current-workspace-only = true;
    };

    "org/gnome/shell/extensions/caffeine" = {
      cli-toggle = false;
      indicator-position-max = 1;
      user-enabled = true;
    };

    "org/gnome/shell/extensions/clipboard-indicator" = {
      toggle-menu = [ "<Super>v" ];
    };

    "org/gnome/shell/extensions/ddcbrightness" = {
      brightness-down = [ "<Alt><Shift>F1" ];
      brightness-up = [ "<Alt><Shift>F2" ];
      link-displays = false;
    };

    "org/gnome/shell/keybindings" = {
      show-screenshot-ui = [ "<Shift><Super>s" ];
      toggle-message-tray = [];
    };

  };
}
