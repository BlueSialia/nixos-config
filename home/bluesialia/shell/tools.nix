{ pkgs, ... }:

{
  home.packages = with pkgs; [
    bat
    bottom
    dust
    eza
    fd
    fzf
    git
    gping
    navi
    nh
    nix-output-monitor
    nix-tree
    nvd
    ouch
    procs
    ripgrep
    sd
    tealdeer
    xh
    zoxide
  ];
}
