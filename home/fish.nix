{ config, ... }:

{
  programs.fish = {
    enable = true;
    shellAliases = {
      "nixrebuild" = "sudo nixos-rebuild switch --flake .#nixos";
      "gadd" = "git add .";
      "sleep" = "systemctl sleep";
      "fzfcat" = "fzf --preview='cat {}'";
      "homerebuild" = "home-manager switch --flake .#paimoddi -b backup";
      "riavvia" = "reboot";
    };
    shellInit = "starship init fish | source";
  };
}
