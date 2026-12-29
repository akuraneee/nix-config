{
  imports = [
    ./home/gnome
    ./home/helium
    ./home/mullvad
    ./home/neovim
    ./home/starship
    ./home/telegram
    ./home/git
  ];

  home.username = "akurane";
  home.homeDirectory = "/home/akurane";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;

  # The system consumes the generated defaults. Leave user overrides writable.
  xdg.mimeApps.enable = true;
  xdg.configFile."mimeapps.list".enable = false;
  xdg.dataFile."applications/mimeapps.list".enable = false;
  xdg.mimeApps.defaultApplications."x-scheme-handler/vscode" = [ "code-url-handler.desktop" ];
}
