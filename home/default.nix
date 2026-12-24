{ pkgs, inputs, ... }: {
  imports = [
    inputs.nixvim.homeModules.nixvim

    ./apps/chat
    ./fonts

    ./shell.nix
    ./terminal.nix
    ./input-method.nix
    ./neovim
    ./yazi.nix
    ./ai.nix
    ./noctalia.nix
    ./umbriel.nix
    ./luciole.nix
    ./git.nix
    ./sioyek.nix # PDF viewer
    ./media.nix # mpv + haruna
    ./cobib.nix # bibliography tracker
    ./cursor-style.nix
    ./gaming.nix # Minecraft launcher (SJMCL)
    ./blog.nix # Astro blog
    ./tldr.nix
    ./pandoc.nix # document conversion
    ./office.nix # LibreOffice
  ];

  home.username = "koishi";
  home.homeDirectory = "/home/koishi";
  home.stateVersion = "26.11";

  xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;

  home.packages = with pkgs; [
    ripgrep
    fd
    btop
    fastfetch
    jq
    unzip
    bat

    # Music player
    tauon
    playerctl

    # pdftotext
    poppler-utils

    # Video/audio processing
    ffmpeg
  ];
}
