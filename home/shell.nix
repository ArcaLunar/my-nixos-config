# NOTE: Setup ZSH + Starship + Yazi + Direnv

{ ... }: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # NOTE: shortkeys for daily maintenance
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake ~/nixos-configuration#nixos";
      nrt = "sudo nixos-rebuild test --flake ~/nixos-configuration#nixos";
      nfu = "nix flake update --flake ~/nixos-configuration";
      ngc = "sudo nix-collect-garbage --delete-older-than 7d";
      ll = "ls -la";
    };
  };

  # Cross-shell prompt, starship
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      character = {
        success_symbol = "[\\$](bold green)";
        error_symbol = "[\\$](bold red)";
      };
    };
  };

  # Terminal file manager, yazi
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    shellWrapperName = "y";
  };

  # Project-wise development environment loading
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };
}

