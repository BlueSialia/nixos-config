{ pkgs, ... }:

{
  home.packages = with pkgs; [
    kdePackages.kdenlive
    losslesscut-bin
    moonlight-qt
    obs-studio
    stremio-linux-shell
    vlc
  ];
}
