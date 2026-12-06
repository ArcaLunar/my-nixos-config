{ inputs, pkgs, ... }:
let
  aiPkgs = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
in {
  home.packages = [
    aiPkgs.claude-code
    aiPkgs.codex
    aiPkgs.dsh
    aiPkgs.antigravity-cli
    aiPkgs.antigravity-hub
    aiPkgs.cc-switch-cli
  ];
}
