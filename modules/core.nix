{ pkgs, ... }: {
  imports = [
    ./development.nix
  ];

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;

    extra-substituters = [
      "https://cache.numtide.com"
    ];
    extra-trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
    ];
  };	

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  nixpkgs.config.allowUnfree = true;

  # NOTE: make 3rd-party binary linking out-of-box
  programs.nix-ld.enable = true;

  # NOTE: enable ZSH at system level and keep it as the default shell;
  # bash is also enabled (NixOS default) as a fallback shell
  programs.zsh.enable = true;
  programs.bash.enable = true;
  users.defaultUserShell = pkgs.zsh;

  # Map Capslock
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings.main.capslock = "overload(control, esc)";
    };
  };

  environment.systemPackages = with pkgs; [
    git
    neovim
    curl
    wget
    xwayland-satellite
  ];

  fonts.packages = with pkgs; [
    corefonts
  ];
}
