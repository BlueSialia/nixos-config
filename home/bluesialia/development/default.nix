{ ... }:

{
  imports = [
    ./tools.nix
  ];

  programs.mise = {
    enable = true;
  };
}
