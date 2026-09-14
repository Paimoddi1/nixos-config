{
  config,
  pkgs,
  lib,
  ...
}:

{
  programs.git = {
    enable = true;
    userName = "Francescotinti";
    userEmail = "fratinti@proton.me";
    extraConfig = {
      core.editor = "neovim";
      init.defaultBranch = "main";
    };
  };
}
