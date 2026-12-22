{ inputs, config, lib, pkgs, ... }:
let
  sessionDir = "/etc/wayland-sessions";
  sessionNames = lib.concatMap (pkg: pkg.providedSessions) config.services.displayManager.sessionPackages;
  validSessions = lib.concatMapStringsSep "|" (name: "${sessionDir}/${name}.desktop") sessionNames;
in {
  imports = [
    inputs.noctalia.nixosModules.default
    inputs.umbriel.nixosModules.default
    inputs.luciole.nixosModules.default
  ];

  # Noctalia's Official Cachix Cache
  nix.settings = {
    extra-substituters = [
    	"https://noctalia.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  # Enable NIRI
  programs.niri.enable = true;

  # Umbriel is available as a session alongside niri.
  programs.umbriel.enable = true;

  # Luciole file manager (GVfs provides Trash and remote locations).
  programs.luciole.enable = true;
  services.gvfs.enable = true;

  # Enable Noctalia v5 and other services, including WiFi, Bluetooth, Power, PowerMgmt
  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  # DDC/CI monitor brightness control (used by Noctalia for external monitors)
  hardware.i2c.enable = true;

  # Expose session desktop entries at a stable path. The store path of
  # sessionData.desktops changes on rebuilds, which would invalidate
  # tuigreet's remembered session path.
  environment.etc = lib.listToAttrs (
    lib.concatMap (
      pkg:
      map (name: {
        name = "wayland-sessions/${name}.desktop";
        value.source = "${pkg}/share/wayland-sessions/${name}.desktop";
      }) pkg.providedSessions
    ) config.services.displayManager.sessionPackages
  );

  # Greetd Login Manager
  # tuigreet has no default-session flag and sorts entries by Name, so Niri
  # would be preselected. Seed the remembered session with Umbriel instead.
  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        command = "${pkgs.writeShellScriptBin "greetd-tuigreet" ''
          state=/var/cache/tuigreet/lastsession-path
          default=${sessionDir}/umbriel.desktop
          case "$(cat "$state" 2>/dev/null || true)" in
            ${validSessions})
              ;;
            *)
              printf '%s' "$default" > "$state"
              ;;
          esac
          exec ${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session --sessions ${sessionDir}
        ''}/bin/greetd-tuigreet";
        user = "greeter";
      };
    };
  };

  # Font aliases; font packages are installed per-user in home/fonts.
  # Mirror any changes in home/fonts/default.nix (Steam only sees user-level
  # fontconfig config inside its pressure-vessel runtime).
  fonts = {
    fontconfig = {
      enable = true;
      allowBitmaps = true;
      useEmbeddedBitmaps = true;
      # Latin text uses the first font in each list; fontconfig then falls
      # back per glyph, so CJK characters switch to LXGW Wenkai.
      defaultFonts = {
        sansSerif = [
          "Source Sans 3"
          "LXGW Wenkai"
          "Noto Sans CJK SC"
        ];
        serif = [
          "Source Serif 4"
          "LXGW Wenkai"
          "Noto Serif CJK SC"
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

  # NOTE: fcitx5 IM is configured per-user in home/input-method.nix.

  # By default, ask Electron/Chrome use Wayland
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  environment.systemPackages = with pkgs; [
    ddcutil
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
