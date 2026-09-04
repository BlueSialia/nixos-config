{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    aha
    ethtool
    ffmpeg
    file
    fio
    glmark2
    lz4
    p7zip
    pciutils
    sysbench
    tcpdump
    trippy
    unrar
    usbutils
    vkmark
    zstd
  ];
}
