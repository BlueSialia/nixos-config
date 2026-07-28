{ pkgs, ... }:

{
  home.packages = with pkgs; [
    azahar
    cemu
    citron
  ];
}
