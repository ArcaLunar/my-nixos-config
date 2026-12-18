{ inputs, pkgs, ... }: {
  # Nix-Gaming's Official Cachix Cache
  nix.settings = {
    extra-substituters = [
      "https://nix-gaming.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
    ];
  };

  environment.systemPackages = with inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system}; [
    osu-stable
    osu-lazer-bin
  ];

  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
    # remotePlay.openFirewall = true;
    # localNetworkGameTransfers.openFirewall = true;
  };

  programs.gamemode.enable = true;
  programs.steam.protontricks.enable = true;
}
