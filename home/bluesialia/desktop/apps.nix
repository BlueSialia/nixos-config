{ pkgs, ... }:

let
  # Chromium's WebRTC lets Vesktop change the system mic volume; disable it.
  # https://github.com/Vencord/Vesktop/issues/161
  vesktop = pkgs.vesktop.overrideAttrs (prev: {
    desktopItems = map
      (item: item.override {
        exec = "vesktop --disable-features=WebRtcAllowInputVolumeAdjustment %U";
      })
      prev.desktopItems;
  });
in
{
  home.packages = with pkgs; [
    bitwarden-desktop
    # bwrap runtime dependency for Zed's sandboxed terminal commands
    bubblewrap
    joplin-desktop
    kdePackages.kate
    orca-slicer
    scanmem
    sweethome3d.application
    vesktop
    zed-editor
  ];

  xdg.configFile."autostart/bitwarden.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Bitwarden
    Exec=${pkgs.bitwarden-desktop}/bin/bitwarden --autostart
    NoDisplay=false
    Hidden=false
  '';
}
