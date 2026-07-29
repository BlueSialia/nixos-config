{ pkgs, ... }:

{
  home.packages = with pkgs; [
    kdePackages.kdenlive
    losslesscut-bin
    moonlight-qt
    obs-studio
    plex-desktop
    plexamp
    stremio-linux-shell
    vlc
  ];
}
