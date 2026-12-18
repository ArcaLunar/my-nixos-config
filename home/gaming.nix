{ pkgs, inputs, ... }: {
  home.packages = with pkgs; [
    # Minecraft launcher (packaged locally via overlay in modules/gaming.nix)
    sjmcl
  ] ++ (with inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system}; [
    osu-stable
    osu-lazer-bin
  ]);
}
