{ config, pkgs, ... }:

{
  imports = [
    ./audio.nix
    ./bootloader.nix
    ./packages.nix
    ./sddm.nix
    ./user.nix
    ./system.nix
    ./local.nix
    ./network.nix
    ./services.nix
    #./home.nix
  ];
}
