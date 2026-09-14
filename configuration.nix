{ pkgs, config, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/collection.nix
  ];

  system.stateVersion = "26.05";

}
