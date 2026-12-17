{ ... }: {
  programs.sioyek = {
    enable = true;

    config = {
      # enter dark mode on start up, F8 to go back
      # "startup_commands" = [ "toggle_custom_color" ];
      # "custom_background_color" = "0.118 0.118 0.180";
      # "custom_text_color" = "0.804 0.839 0.957";
      # "background_color" = "0.094 0.094 0.145";
      # "dark_mode_contrast" = "0.85";

      # one window per PDF
      "should_launch_new_window" = "1";
      "page_separator_width" = "2";
      "zoom_inc_factor" = "1.1";
      "status_bar_font_size" = "14";
    };

    # Vim keybinds
    bindings = {
      "close_window" = "q";
      "move_down" = "j";
      "move_up" = "k";
      "move_left" = "h";
      "move_right" = "l";
      "screen_down" = [
        "d"
        "<C-d>"
      ];
      "screen_up" = [
        "u"
        "<C-u>"
      ];
      "zoom_in" = "+";
      "zoom_out" = "-";
      "fit_to_page_width_smart" = "w";
      "toggle_custom_color" = "<F8>";
    };
  };

  # set as default PDF viewer
  xdg.configFile."mimeapps.list".force = true;
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "application/pdf" = [ "sioyek.desktop" ];
    };
  };
}
