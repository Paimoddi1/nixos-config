{
  pkgs,
  config,
  lib,
  ...
}:

{
  home.packages = with pkgs; [
    # lsc e autocompletitions
    git
    gnumake
    gcc
    ripgrep
    fd
    lua-language-server
    stylua
    python3
    pyright
    black
    ruff
    nixd
    nixfmt-rfc-style
    hyprls
    # font e temi vari
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    ultimate-oldschool-pc-font-pack
  ];

  fonts.fontconfig.enable = true;
}
