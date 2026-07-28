{ pkgs, ... }:

{
  home.packages = with pkgs; [
    bitwarden-desktop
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
