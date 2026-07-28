{ pkgs, ... }:

{
  imports = [
    ../../lib/nixpkgs-config.nix
  ];

  environment.systemPackages = with pkgs; [
    home-manager
    pciutils
    usbutils
  ];
}
