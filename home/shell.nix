# NOTE: Setup ZSH (default) + Bash + Starship + Yazi + Direnv

{ pkgs, ... }:
let
  # NOTE: shortkeys for daily maintenance, shared by zsh and bash
  shellAliases = {
    nrs = "sudo nixos-rebuild switch --flake ~/nixos-configuration#nixos";
    nrt = "sudo nixos-rebuild test --flake ~/nixos-configuration#nixos";
    nfu = "nix flake update --flake ~/nixos-configuration";
    ngc = "sudo nix-collect-garbage --delete-older-than 7d";
  };

  # NOTE: shell functions, shared by zsh and bash
  shellFunctions = ''
    nixinit() {
      if [ -z "$1" ]; then
        echo "Usage: nixinit <Template>"
        return 1
      fi

      nix flake init -t github:the-nix-way/dev-templates#$1 && echo "use flake" > .envrc && direnv allow
    }
  '';
in
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    defaultKeymap = "emacs";
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
      theme = "";
    };

    inherit shellAliases;
    initContent = shellFunctions;
  };

  # NOTE: bash support (zsh remains the default user shell)
  programs.bash = {
    enable = true;
    enableCompletion = true;

    inherit shellAliases;
    bashrcExtra = shellFunctions;
  };

  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
    icons = "auto";
    git = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
  };

  # Cross-shell prompt, starship
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;

    settings = {
      format = "$all\\[$username@$hostname\\] $character";
      username = {
        show_always = true;
        format = "[$user]($style)";
      };
      hostname = {
        ssh_only = false;
        format = "[komeiji]($style)";
      };
      character = {
        success_symbol = "[\\$](bold green)";
        error_symbol = "[\\$](bold red)";
      };
    };
  };

  # Project-wise development environment loading
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
  };

  xdg.configFile."xdg-desktop-portal-termfilechooser/config".text = ''
    [filechooser]
    cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
    default_dir=$HOME
    env=TERMCMD=foot --app-id=termfilechooser -T FileChooser
    open_mode=suggested
    save_mode=last
  '';
}
