{ pkgs, ... }:

{
  home.packages = with pkgs; [
    goverlay
    heroic
    lutris
    me3
    prismlauncher
    protonup-qt
    vulkan-tools
  ];
}
