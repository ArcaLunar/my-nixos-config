{ pkgs, ... }: {
  # fcitx5 + Rime configuration managed by Home Manager.
  # ~/.config/fcitx5/{config,profile} and Rime's declarative config are
  # symlinked from the Nix store; runtime data (Rime userdb/build/sync,
  # installation.yaml, user.yaml) stays in ~/.local/share/fcitx5/rime.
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

      settings = {
        globalOptions = {
          # Section names are written as top-level keys because
          # formats.ini does not support nested attrsets.
          "Hotkey/TriggerKeys" = {
            "0" = "Super+space";
            "1" = "Zenkaku_Hankaku";
            "2" = "Hangul";
          };
        };

        inputMethod = {
          "Groups/0" = {
            Name = "Default";
            "Default Layout" = "us";
            DefaultIM = "rime";
          };
          "Groups/0/Items/0".Name = "keyboard-us";
          "Groups/0/Items/1".Name = "rime";
          "Groups/0/Items/2".Name = "mozc";
          "Groups/0/Items/3".Name = "hangul";
          "GroupOrder"."0" = "Default";
        };
      };
    };
  };

  xdg.dataFile."fcitx5/rime/default.custom.yaml".text = ''
    patch:
      schema_list:
        - schema: double_pinyin_flypy
        - schema: japanese
        - schema: jyut6ping3
        - schema: latex
  '';
}
