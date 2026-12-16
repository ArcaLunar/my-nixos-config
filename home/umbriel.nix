{ inputs, ... }: {
  imports = [
    inputs.umbriel.homeModules.default
  ];

  programs.umbriel = {
    enable = true;

    # Serialized to $XDG_CONFIG_HOME/umbriel/config.toml.
    # Raw TOML config replicated 1:1 from home/niri/config.kdl.
    settings = ./umbriel/config.toml;
  };
}
