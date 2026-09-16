{ config, ... }:

{
  programs.fish = {
    enable = true;
    shellAliases = {
      "nixrebuild" = "sudo nixos-rebuild switch --flake .#nixos";
      "gadd" = "git add .";
      "sleep" = "systemctl sleep";
    };
    shellInit = "starship init fish | source";
  };
}
