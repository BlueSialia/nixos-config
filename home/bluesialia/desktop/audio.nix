{ pkgs, ... }:

{
  home.packages = with pkgs; [
    audacity
    qpwgraph
  ];

  xdg.configFile."autostart/qpwgraph.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Qpwgraph
    Exec=${pkgs.qpwgraph}/bin/qpwgraph
    NoDisplay=false
    Hidden=false
  '';
}
