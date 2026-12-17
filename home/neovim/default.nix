{ pkgs, inputs, ... }: {
  imports = [
    ./plugins
  ];

  programs.nixvim = {
    enable = true;
    # 与 flake 中 `inputs.nixvim.inputs.nixpkgs.follows = "nixpkgs"` 对齐
    nixpkgs.source = inputs.nixpkgs;

    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };

    opts = {
      number = true;
      relativenumber = true;
      mouse = "a";
      showmode = false;
      termguicolors = true;
      ignorecase = true;
      smartcase = true;
      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      signcolumn = "yes";
    };
  };

  home.packages = with pkgs; [
    # basic tools for build, search, and clipboard under Wayland
    gcc
    gnumake
    tree-sitter
    ripgrep
    fd
    wl-clipboard

    # Nix / Lua / TOML / Markdown
    nixd
    nixfmt
    lua-language-server
    stylua
    taplo
    markdownlint-cli

    # Shell
    bash-language-server
    shellcheck
    shfmt

    # C/C++ / CMake / Typst
    clang-tools
    cmake-language-server
    tinymist
  ];
}
