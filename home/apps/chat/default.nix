{ lib, ... }: {
  imports = [
    ./wechat.nix
    ./qq.nix
    ./telegram.nix
    ./discord.nix
  ];

  home.sessionVariables = {
    NIXOS_OZONE_WL = lib.mkDefault "1";
  };
}
