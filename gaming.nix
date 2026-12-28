{ config, lib, pkgs, inputs, ... }:

let
  stable = inputs.stable.legacyPackages.${pkgs.system};
  master = inputs.master.legacyPackages.${pkgs.system};
  staging = inputs.staging.legacyPackages.${pkgs.system};
in
{
  nixpkgs.overlays = [
    inputs.nur.overlays.default
  ];

  home.packages = with pkgs; [
    prismlauncher
    pcsx2
    rpcs3
    ryubing
    heroic
    protonup-ng
    protontricks
    vkbasalt
    gogdl
    ckan
    noriskclient-launcher
    (tetrio-desktop.override {
      tetrio-plus = inputs.juxgd-nur-specifically.packages.x86_64-linux.tetrio-plus;
      withTetrioPlus = true;
    })
    inputs.apotris.packages.x86_64-linux.apotris
  ];
}
