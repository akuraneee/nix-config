# Generated via dconf2nix: https://github.com/gvolpe/dconf2nix
{ lib, ... }:

with lib.hm.gvariant;

{
  dconf.settings = {
    "org/gnome/Console" = {
      last-window-fullscreen = false;
      last-window-maximised = false;
      last-window-size = mkTuple [ 732 528 ];
    };

    "org/gnome/Showtime/State" = {
      is-maximized = false;
    };

    "org/gnome/control-center" = {
      last-panel = "power";
      window-state = mkTuple [ 980 640 false ];
    };

    "org/gnome/desktop/app-folders" = {
      folder-children = [ "System" "YaST" "Pardus" "de1a2eb7-795f-4f76-a061-50fd16e4d439" "0e280162-f486-4916-944c-b034d7fb944b" ];
    };

    "org/gnome/desktop/app-folders/folders/0e280162-f486-4916-944c-b034d7fb944b" = {
      apps = [ "Disco Elysium.desktop" "Deadlock.desktop" "THE FINALS.desktop" "Hollow Knight.desktop" "Celeste.desktop" ];
      name = "Games";
    };

    "org/gnome/desktop/app-folders/folders/168eb27e-06f5-4f78-b491-4010006a61ec" = {
      apps = [ "Disco Elysium.desktop" "Celeste.desktop" "Deadlock.desktop" "THE FINALS.desktop" ];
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

    "org/gnome/desktop/app-folders/folders/ac8267cb-0427-47a4-a760-f7c919b56734" = {
      apps = [ "org.prismlauncher.PrismLauncher.desktop" "horizon-launcher.desktop" ];
      name = "Games";
    };

    "org/gnome/desktop/app-folders/folders/de1a2eb7-795f-4f76-a061-50fd16e4d439" = {
      apps = [ "vim.desktop" "nvim.desktop" "it.mijorus.gearlever.desktop" "cups.desktop" "org.gnome.Yelp.desktop" "org.gnome.Showtime.desktop" "firefox.desktop" "org.gnome.Snapshot.desktop" "org.gnome.Characters.desktop" "org.gnome.Console.desktop" "org.gnome.Tour.desktop" "org.gnome.Contacts.desktop" "org.gnome.Calculator.desktop" "org.gnome.Weather.desktop" "org.gnome.clocks.desktop" "org.gnome.Maps.desktop" "org.gnome.Extensions.desktop" "org.gnome.SimpleScan.desktop" "org.gnome.Settings.desktop" "org.gnome.seahorse.Application.desktop" "org.gnome.font-viewer.desktop" "org.gnome.Loupe.desktop" "org.gnome.Decibels.desktop" "org.gnome.Connections.desktop" "org.gnome.Papers.desktop" "org.gnome.Epiphany.desktop" "org.gnome.Calendar.desktop" "org.gnome.Music.desktop" "org.gnome.TextEditor.desktop" "nvidia-settings.desktop" "org.gnome.Software.desktop" "net.davidotek.pupgui2.desktop" "upscayl.desktop" "horizon-launcher.desktop" "nixos-manual.desktop" "com.mattjakeman.ExtensionManager.desktop" "LocalSend.desktop" "gpu-screen-recorder.desktop" "Aimtastic.desktop" "Dragon's Dogma 2.desktop" "Overwatch.desktop" ];
      name = "trash";
      translate = false;
    };

    "org/gnome/desktop/background" = {
      picture-options = "zoom";
      picture-uri = "file:///home/akurane/.config/background";
      picture-uri-dark = "file:///home/akurane/.config/background";
      primary-color = "#3a4ba0";
      secondary-color = "#2f302f";
    };

    "org/gnome/desktop/input-sources" = {
      mru-sources = [ (mkTuple [ "xkb" "us" ]) (mkTuple [ "xkb" "ru" ]) ];
      sources = [ (mkTuple [ "xkb" "us" ]) (mkTuple [ "xkb" "ru" ]) ];
      xkb-options = [ "grp:caps_toggle" ];
    };

    "org/gnome/desktop/interface" = {
      accent-color = "slate";
      color-scheme = "prefer-dark";
      gtk-theme = "adw-gtk3-dark";
    };

    "org/gnome/desktop/notifications" = {
      application-children = [ "org-gnome-console" "gnome-power-panel" "mullvad-vpn" "org-telegram-desktop" "com-mitchellh-ghostty" "gnome-about-panel" "helium" "steam" "org-gnome-software" ];
      show-banners = true;
    };

    "org/gnome/desktop/notifications/application/com-mitchellh-ghostty" = {
      application-id = "com.mitchellh.ghostty.desktop";
    };

    "org/gnome/desktop/notifications/application/com-pocoguy-muse" = {
      application-id = "com.pocoguy.Muse.desktop";
    };

    "org/gnome/desktop/notifications/application/dev-zed-zed" = {
      application-id = "dev.zed.Zed.desktop";
    };

    "org/gnome/desktop/notifications/application/discord" = {
      application-id = "discord.desktop";
    };

    "org/gnome/desktop/notifications/application/equibop" = {
      application-id = "equibop.desktop";
    };

    "org/gnome/desktop/notifications/application/gnome-about-panel" = {
      application-id = "gnome-about-panel.desktop";
    };

    "org/gnome/desktop/notifications/application/gnome-power-panel" = {
      application-id = "gnome-power-panel.desktop";
    };

    "org/gnome/desktop/notifications/application/gnome-printers-panel" = {
      application-id = "gnome-printers-panel.desktop";
    };

    "org/gnome/desktop/notifications/application/helium" = {
      application-id = "helium.desktop";
    };

    "org/gnome/desktop/notifications/application/md-obsidian-obsidian" = {
      application-id = "md.obsidian.Obsidian.desktop";
    };

    "org/gnome/desktop/notifications/application/mullvad-vpn" = {
      application-id = "mullvad-vpn.desktop";
    };

    "org/gnome/desktop/notifications/application/org-gnome-console" = {
      application-id = "org.gnome.Console.desktop";
    };

    "org/gnome/desktop/notifications/application/org-gnome-nautilus" = {
      application-id = "org.gnome.Nautilus.desktop";
    };

    "org/gnome/desktop/notifications/application/org-gnome-showtime" = {
      application-id = "org.gnome.Showtime.desktop";
    };

    "org/gnome/desktop/notifications/application/org-gnome-software" = {
      application-id = "org.gnome.Software.desktop";
    };

    "org/gnome/desktop/notifications/application/org-prismlauncher-prismlauncher" = {
      application-id = "org.prismlauncher.PrismLauncher.desktop";
    };

    "org/gnome/desktop/notifications/application/org-telegram-desktop" = {
      application-id = "org.telegram.desktop.desktop";
    };

    "org/gnome/desktop/notifications/application/ru-linux-gaming-portproton" = {
      application-id = "ru.linux_gaming.PortProton.desktop";
    };

    "org/gnome/desktop/notifications/application/steam" = {
      application-id = "steam.desktop";
    };

    "org/gnome/desktop/notifications/application/transmission-gtk" = {
      application-id = "transmission-gtk.desktop";
    };

    "org/gnome/desktop/notifications/application/upscayl" = {
      application-id = "upscayl.desktop";
    };

    "org/gnome/desktop/notifications/application/vesktop" = {
      application-id = "vesktop.desktop";
    };

    "org/gnome/desktop/peripherals/mouse" = {
      accel-profile = "flat";
      speed = -0.7;
    };

    "org/gnome/desktop/peripherals/touchpad" = {
      two-finger-scrolling-enabled = true;
    };

    "org/gnome/desktop/screensaver" = {
      color-shading-type = "solid";
      picture-options = "zoom";
      picture-uri = "file:///nix/store/05c198m76bp6lrrgyy8c1jiw9vgdlyh3-simple-blue-2016-02-19/share/backgrounds/nixos/nix-wallpaper-simple-blue.png";
      primary-color = "#3a4ba0";
      secondary-color = "#2f302f";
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

    "org/gnome/epiphany/state" = {
      is-maximized = false;
      window-size = mkTuple [ 1024 768 ];
    };

    "org/gnome/login-screen" = {
      enable-smartcard-authentication = false;
      enable-switchable-authentication = false;
    };

    "org/gnome/nautilus/compression" = {
      default-compression-format = "tar.xz";
    };

    "org/gnome/nautilus/preferences" = {
      migrated-gtk-settings = true;
    };

    "org/gnome/nautilus/window-state" = {
      initial-size = mkTuple [ 890 550 ];
      initial-size-file-chooser = mkTuple [ 890 550 ];
      maximized = false;
    };

    "org/gnome/settings-daemon/plugins/color" = {
      night-light-schedule-automatic = false;
    };

    "org/gnome/settings-daemon/plugins/housekeeping" = {
      donation-reminder-last-shown = mkInt64 1795086096926436;
    };

    "org/gnome/settings-daemon/plugins/media-keys" = {
      custom-keybindings = [ "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/" "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/" "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/" ];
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
      disable-user-extensions = false;
      disabled-extensions = [ "display-brightness-ddcutil@themightydeity.github.com" ];
      enabled-extensions = [ "appindicatorsupport@rgcjonas.gmail.com" "clipboard-indicator@tudmotu.com" "appindicatorsupport@rgcjonas.gmail.com" "clipboard-indicator@tudmotu.com" "appindicatorsupport@rgcjonas.gmail.com" "clipboard-indicator@tudmotu.com" "ddcbrightness@lucaso.io" "caffeine@patapon.info" "appindicatorsupport@rgcjonas.gmail.com" "clipboard-indicator@tudmotu.com" "ddcbrightness@lucaso.io" "caffeine@patapon.info" "appindicatorsupport@rgcjonas.gmail.com" "clipboard-indicator@tudmotu.com" "ddcbrightness@lucaso.io" "caffeine@patapon.info" "gpu-screen-recorder@dec05eba.com" "appindicatorsupport@rgcjonas.gmail.com" "clipboard-indicator@tudmotu.com" "ddcbrightness@lucaso.io" "caffeine@patapon.info" ];
      favorite-apps = [ "helium.desktop" "com.mitchellh.ghostty.desktop" "org.gnome.Nautilus.desktop" "org.telegram.desktop.desktop" "md.obsidian.Obsidian.desktop" "feishin.desktop" "mullvad-vpn.desktop" "dev.zed.Zed.desktop" ];
      welcome-dialog-last-shown-version = "50.6";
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

    "org/gnome/shell/extensions/dashcraft" = {
      autohide = true;
      background-transparency = 17;
      custom-background = true;
      intellihide = false;
      show-badges = true;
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

    "org/gnome/shell/world-clocks" = {
      locations = [];
    };

    "org/gnome/software" = {
      check-timestamp = mkInt64 1796131100;
      first-run = false;
      flatpak-purge-timestamp = mkInt64 1796139580;
    };

    "org/gnome/tweaks" = {
      show-extensions-notice = false;
    };

  };
}
