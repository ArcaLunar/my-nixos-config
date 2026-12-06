{ inputs, pkgs, ... }: {
  imports = [
    inputs.noctalia.nixosModules.default
  ];

  # Noctalia's Official Cachix Cache
  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  # Enable NIRI
  programs.niri.enable = true;

  # Enable Noctalia v5 and other services, including WiFi, Bluetooth, Power, PowerMgmt
  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  # Greetd Login Manager
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd niri-session";
	user = "greeter";
      };
    };
  };

  environment.systemPackages = with pkgs; [
    foot
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
