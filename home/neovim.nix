{ pkgs, ... }: {
  home.packages = with pkgs; [
    # basic tools for build, search, and clipboard under Wayland
    gcc
    gnumake
    tree-sitter
    ripgrep
    fd
    wl-clipboard

    # Nix and Lua and text
    nixd
    nixfmt
    lua-language-server
    stylua
    taplo
    markdownlint-cli
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  programs.zsh.shellAliases = {
    vi = "nvim";
    vim = "nvim";
  };
}
