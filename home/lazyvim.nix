{ pkgs, inputs, ... }:

{
  imports = [
    inputs.lazyvim.homeManagerModules.default
  ];

  programs.neovim = {
    enable = true;
    extraConfig = "set norelativenumber";

    plugins = with pkgs.vimPlugins; [
      nvim-treesitter.withAllGrammars
      telescope-nvim
      gitsigns-nvim
    ];
  };

  programs.lazyvim = {
    enable = true;

    extras = {
      lang.nix.enable = true;
      lang.python.enable = true;
      lang.json.enable = true;
    };
  };
}
