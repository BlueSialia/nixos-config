{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    ethtool
    ffmpeg
    file
    lz4
    p7zip
    pciutils
    unrar
    usbutils
    zstd
  ];
}
