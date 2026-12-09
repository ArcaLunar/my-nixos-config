{ inputs, pkgs, ... }: {
  imports = [
    inputs.noctalia.nixosModules.default
    inputs.umbriel.nixosModules.default
    inputs.luciole.nixosModules.default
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

  # Umbriel is configured but disabled; niri remains the active session.
  programs.umbriel.enable = false;

  # Luciole file manager (GVfs provides Trash and remote locations).
  programs.luciole.enable = true;
  services.gvfs.enable = true;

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

  # CJK fonts, Emoji, Terminal Nerd Font
  fonts = {
    packages = with pkgs; [
      fixedsys-excelsior
      ultimate-oldschool-pc-font-pack
      lxgw-wenkai
      lxgw-wenkai-screen
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      nerd-fonts.jetbrains-mono
    ];
    fontconfig = {
      enable = true;
      allowBitmaps = true;
      useEmbeddedBitmaps = true;
      defaultFonts = {
        sansSerif = [
          "LXGW Wenkai"
          "Noto Sans CJK SC"
          "Noto Sans"
        ];
        serif = [
          "LXGW Wenkai"
          "Noto Serif CJK SC"
          "Noto Serif"
        ];
        monospace = [
          "JetbrainsMono Nerd Font"
          "LXGW Wenkai Mono"
          "Noto Sans Mono CJK SC"
        ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
  };

  # NOTE: fcitx5 IM
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-gtk
        fcitx5-rime
        fcitx5-mozc
        fcitx5-hangul
      ];
    };
  };

  # By default, ask Electron/Chrome use Wayland
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  environment.systemPackages = with pkgs; [
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  # NOTE: Capslock Behaviour
  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = [ "*" ];
        settings = {
          main = {
            capslock = "overload(control, esc)";
          };
        };
      };
    };
  };

  # Termfilechooser
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-termfilechooser
    ];
    config = {
      common."org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];
      niri."org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];
    };
  };
}
