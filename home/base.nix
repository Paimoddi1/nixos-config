{
  config,
  pkgs,
  inputs,
  ...
}:

{
  home = {
    username = "paimoddi";
    homeDirectory = "/home/paimoddi";
    stateVersion = "26.05";
    enableNixpkgsReleaseCheck = false;
  };

  imports = [
    ./lazyvim.nix
    ./git.nix
    ./packages.nix
    ./pointer.nix
    ./kitty.nix
    ./mango.nix
    ./fish.nix
    ./superfile.nix
  ];

  programs.home-manager.enable = true;

  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    ultimate-oldschool-pc-font-pack
  ];
}
