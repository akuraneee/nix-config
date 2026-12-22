{ pkgs, ... }:

{
  xdg.configFile."mimeapps.list".enable = false;
  xdg.dataFile."applications/mimeapps.list".enable = false;
  programs.fish.functions.strata = ''
    set -lx LD_LIBRARY_PATH /run/opengl-driver/lib ${pkgs.stdenv.cc.cc.lib}/lib $LD_LIBRARY_PATH
    command strata $argv
  '';
}
