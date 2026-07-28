{ pkgs, ... }:

{
  home.packages = with pkgs; [
    goverlay
    heroic
    lutris
    prismlauncher
    protonup-qt
  ];
}
