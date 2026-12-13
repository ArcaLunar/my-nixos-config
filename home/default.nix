{ pkgs, ... }: {
  imports = [
    ./apps/chat
    ./fonts

    ./shell.nix
    ./terminal.nix
    ./neovim.nix
    ./yazi.nix
    ./ai.nix
    ./noctalia.nix
    ./umbriel.nix
    ./luciole.nix
    ./git.nix
    ./sioyek.nix # PDF viewer
    ./cobib.nix # bibliography tracker
    ./cursor-style.nix
    ./blog.nix # Astro blog
    ./tldr.nix
    ./pandoc.nix # document conversion
  ];

  home.username = "koishi";
  home.homeDirectory = "/home/koishi";
  home.stateVersion = "26.11";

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

    # pdftotext
    poppler-utils

    # Video/audio processing
    ffmpeg
  ];
}
