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

  xdg.configFile."home-manager/home.nix".text = ''
    # Managed by home-manager — points to the flake.
    # Run home-manager commands from ~/Projects/nixos-config or use --flake.
    { ... }: {
      home.username = "bluesialia";
      home.homeDirectory = "/home/bluesialia";
      home.stateVersion = "26.05";
    }
  '';
}
