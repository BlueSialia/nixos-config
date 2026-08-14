{ pkgs, ... }:

let
  src = pkgs.fetchzip {
    url = "https://github.com/rxappdev/RememberWindowPositions/archive/9b800b15dfbaf910d603c87d1f81112462d4f0cf.tar.gz";
    hash = "sha256-mGsusiq8cbnWe8Q416/9XQic1DnLrieht6eN6qSCZSA=";
    stripRoot = false;
  };
in
{
  home.file.".local/share/kwin/scripts/rememberwindowpositions" = {
    source = "${src}/RememberWindowPositions-9b800b15dfbaf910d603c87d1f81112462d4f0cf/src";
    recursive = true;
  };
}
