{ config, lib, pkgs, inputs, ... }:

let
  stable = inputs.stable.legacyPackages.${pkgs.system};
  master = inputs.master.legacyPackages.${pkgs.system};
  staging = inputs.staging.legacyPackages.${pkgs.system};
in
{
  home.packages = with pkgs; [
    godot-mono
    vscodium-fhs
  ];

  home.sessionVariables = lib.mergeAttrsList [
    {
      GODOT4_BIN = "${pkgs.godot-mono.out}/bin/godot-mono";

    }
  ];
}
