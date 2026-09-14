{ config, ... }:

{
  programs.fish = {
    enable = true;
    shellAliases = {
      "nixrebuild" = "sudo nixos-rebuild switch --flake .#nixos";
    };
    shellInit = "starship init fish | source";
  };
}
