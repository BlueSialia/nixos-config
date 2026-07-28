{ pkgs, ... }:

{
  home.packages = with pkgs; [
    curl
    deadnix
    delta
    hyperfine
    jaq
    just
    kondo
    nixfmt
    statix
    tokei
    wget
  ];
}
