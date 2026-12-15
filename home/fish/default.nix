{
  programs.fish = {
    enable = true;
    shellInit = ''
      fish_add_path -g ~/.local/bin ~/.spicetify
    '';
    shellAliases.z = "cd ..";
  };
}
