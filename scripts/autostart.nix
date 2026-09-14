{ pkgs }:

pkgs.writeShellScriptBin "autostart" ''
  ${pkgs.swaybg}/bin/swaybg -i ~/Pictures/wallhaven-8x3eej.png
''
