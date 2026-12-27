{ pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    shellIntegration.enableFishIntegration = true;
    settings = {
      shell = "fish";
    };

    font = {
      name = "PxPlus IBM VGA 8x16";
      size = 14.0;
    };

    themeFile = "Arthur";

    settings = {
      dynamic_background_opacity = true;
      background_opacity = "0.5";
      background_blur = 5;
      cursor_shape = "beam";
      cursor_text_color = "#ffffff";
      cursor_trail = 1;
      cursor_trail_color = "#ffffff";
      scrollback_lines = 10000;
      confirm_os_window_close = 0;
      disable_ligatures = "always";
      tab_bar_style = "powerline";
    };
  };
}
