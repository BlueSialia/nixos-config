{ ... }:

{
  imports = [
    ./core
    ./desktop
    ./development
    ./gaming
    ./shell
  ];

  home.username = "bluesialia";
  home.homeDirectory = "/home/bluesialia";

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
}
