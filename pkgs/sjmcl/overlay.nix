final: prev: {
  sjmcl-unwrapped = final.callPackage ./unwrapped.nix { };
  sjmcl = final.callPackage ./package.nix { };
}
