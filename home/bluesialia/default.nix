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

  # Version-matched home-manager CLI, built from the flake's home-manager input.
  programs.home-manager.enable = true;
}
