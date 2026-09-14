{
  pkgs,
  config,
  lib,
  ...
}:

{
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    package = pkgs.hackneyed;
    name = "hackneyed";
    size = 24;
  };
}
