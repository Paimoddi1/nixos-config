{
  config,
  pkgs,
  lib,
  ...
}:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Francescotinti";
        email = "fratinti@proton.me";
        core.editor = "neovim";
        init.defaultBranch = "main";
      };
    };
  };
}
