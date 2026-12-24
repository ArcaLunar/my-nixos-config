{
  description = "My NixOS Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    umbriel.url = "github:noctalia-dev/umbriel/cachix";
    luciole.url = "github:noctalia-dev/luciole/cachix";
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # AI coding tools
    llm-agents.url = "github:numtide/llm-agents.nix";

    # CoBib: Paper manager in TUI
    cobib-src = {
      url = "github:mrossinek/cobib";
      flake = false;
    };
    bibtexparser-v2-src = {
      url = "github:sciunto-org/python-bibtexparser/main";
      flake = false;
    };

    # Nix-Gaming
    nix-gaming.url = "github:fufexan/nix-gaming";
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    {
      nixosConfigurations.komeiji = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          inherit inputs;
        };
        modules = [
          ./hosts/nixos
          ./modules/core.nix
          ./modules/desktop.nix
          ./modules/gaming.nix
          ./modules/networking.nix
          ./modules/containers.nix

          # NOTE: Low latency audio
          inputs.nix-gaming.nixosModules.pipewireLowLatency

          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            # Back up existing unmanaged files (e.g. ~/.config/fcitx5) instead
            # of failing activation when Home Manager starts managing them.
            home-manager.backupFileExtension = "hm-backup";
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.koishi = import ./home;
          }
        ];
      };
    };

}
