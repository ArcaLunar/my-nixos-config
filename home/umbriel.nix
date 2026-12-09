{ inputs, ... }: {
  imports = [
    inputs.umbriel.homeModules.default
  ];

  programs.umbriel = {
    # Disabled: niri is still the active compositor.
    enable = false;

    # Serialized to $XDG_CONFIG_HOME/umbriel/config.toml.
    # Keybinds are intentionally left at Umbriel's built-in defaults.
    settings = {
      general.autostart = [ "noctalia" ];

      appearance.blur = {
        radius = 3;
      };

      input.keyboard = {
        numlock_toggle = true;
      };
    };
  };
}
