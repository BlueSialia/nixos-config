{ pkgs, ... }:

{
  home.packages = with pkgs; [
    bandwhich
    bat
    bottom
    doggo
    dust
    eza
    fd
    fzf
    git
    gping
    hexyl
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
    trashy
    xh
    qsv
    zoxide
  ];

  # direnv + nix-direnv — auto-loads nix devShells when cd'ing into a project.
  # After this, just add `use flake` to your project's .envrc and run `direnv allow`.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
