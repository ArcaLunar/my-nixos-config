{ inputs, ... }: {
  imports = [
    inputs.luciole.homeModules.default
  ];

  programs.luciole = {
    enable = true;

    # Serialized to $XDG_CONFIG_HOME/luciole/config.toml.
    settings = {
      browser = {
        view_mode = "grid";
        show_hidden = false;
      };
    };
  };
}
