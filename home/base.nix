{
  config,
  pkgs,
  inputs,
  ...
}:

{
  home.username = "paimoddi";
  home.homeDirectory = "/home/paimoddi";
  home.stateVersion = "26.05";

  imports = [
    ./lazyvim.nix
    ./git.nix
    ./packages.nix
    ./pointer.nix
    ./kitty.nix
    ./mango.nix
    ./fish.nix
  ];

  programs.home-manager.enable = true;

  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    ultimate-oldschool-pc-font-pack
  ];
}
