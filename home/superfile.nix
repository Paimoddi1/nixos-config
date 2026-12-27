{ config, ... }:

{
  programs.superfile = {
    enable = true;
    hotkeys = {
      #-- Basic Actions
      confirm = [
        "enter"
        ""
      ];
      quit = [
        "ctrl+c"
        ""
      ]; # a.k.a. "theprimeagen troller"
      cd_quit = [
        "Q"
        ""
      ];

      #-- Navigation
      list_up = [
        "k"
        ""
      ];
      list_down = [
        "j"
        ""
      ];
      page_up = [
        "pgup"
        ""
      ];
      page_down = [
        "pgdown"
        ""
      ];

      #-- File Panel Controls
      create_new_file_panel = [
        "n"
        ""
      ];
      close_file_panel = [
        "q"
        ""
      ];
      next_file_panel = [
        "tab"
        ""
      ];
      previous_file_panel = [
        "shift+tab"
        ""
      ];
      split_file_panel = [
        "N"
        ""
      ];
      toggle_file_preview_panel = [
        "f"
        ""
      ];
      open_sort_options_menu = [
        "o"
        ""
      ];
      toggle_reverse_sort = [
        "R"
        ""
      ];

      #-- Focus Manipulation
      focus_on_process_bar = [
        "ctrl+p"
        ""
      ];
      focus_on_sidebar = [
        "ctrl+s"
        ""
      ];
      focus_on_metadata = [
        "ctrl+d"
        ""
      ];

      #-- File/Dir Creation/Renaming
      file_panel_item_create = [
        "a"
        ""
      ];
      file_panel_item_rename = [
        "r"
        ""
      ];

      #-- Main File Operations
      copy_items = [
        "y"
        ""
      ];
      cut_items = [
        "x"
        ""
      ];
      paste_items = [
        "p"
        ""
      ];
      delete_items = [
        "d"
        ""
      ];
      permanently_delete_items = [
        "D"
        ""
      ];

      #-- Archive Manipulation
      extract_file = [
        "ctrl+e"
        ""
      ];
      compress_file = [
        "ctrl+a"
        ""
      ];

      #-- Editor Actions
      open_file_with_editor = [
        "e"
        ""
      ];
      open_current_directory_with_editor = [
        "E"
        ""
      ];

      #-- Other Actions
      pinned_directory = [
        "P"
        ""
      ];
      toggle_dot_file = [
        "."
        ""
      ];
      change_panel_mode = [
        "m"
        ""
      ];
      open_help_menu = [
        "?"
        ""
      ];
      open_spf_prompt = [
        ">"
        ""
      ];
      open_command_line = [
        ":"
        ""
      ];
      open_zoxide = [
        "z"
        ""
      ];
      copy_path = [
        "Y"
        ""
      ];
      copy_present_working_directory = [
        "c"
        ""
      ];
      toggle_footer = [
        "ctrl+f"
        ""
      ];
      comfirm_typing = [
        "enter"
        ""
      ];
      cancel_typing = [
        "esc"
        ""
      ];
      parent_directory = [
        "-"
        ""
      ];
      search_bar = [
        "/"
        ""
      ];
      calculate_directory_size = [
        "space"
        ""
      ];
      file_panel_select_mode_items_select_down = [ "J" ];
      file_panel_select_mode_items_select_up = [ "K" ];
      file_panel_select_all_items = [ "A" ];
    };
    settings = {
      auto_check_update = false;
      border_bottom = "─";
      border_bottom_left = "╰";
      border_bottom_right = "╯";
      border_left = "│";
      border_middle_left = "├";
      border_middle_right = "┤";
      border_right = "│";
      border_top = "─";
      border_top_left = "╭";
      border_top_right = "╮";
      case_sensitive_sort = false;
      cd_on_quit = false;
      code_previewer = "";
      debug = false;
      default_directory = ".";
      default_open_file_preview = true;
      default_sort_type = 0;
      dir_editor = "";
      editor = "neovim";
      file_preview_width = 0;
      file_size_use_si = false;
      ignore_missing_fields = false;
      nerdfont = true;
      shell_close_on_success = false;
      show_image_preview = true;
      sidebar_width = 20;
      sort_order_reversed = false;
      theme = "0x96f";
      transparent_background = true;
      metadata = false;
      enable_md5_checksum = false;
      zoxide_support = false;
      show_panel_footer_info = true;
      page_scroll_size = 0;
      file_panel_extra_columns = 0;
      file_panel_name_percent = 50;
      show_select_icons = true;
      enable_file_preview_border = false;
      sidebar_sections = [
        "home"
        "pinned"
        "disks"
      ];

    };
  };
}
