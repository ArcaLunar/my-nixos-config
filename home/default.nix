{ pkgs, ... }: {
  imports = [
    ./shell.nix
    ./terminal.nix
    ./neovim.nix
    ./yazi.nix
    ./ai.nix
    ./noctalia.nix
    ./git.nix
    ./sioyek.nix # PDF viewer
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
  ];
}
