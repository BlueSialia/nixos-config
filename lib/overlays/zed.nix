# Track zed-editor from nixpkgs-unstable instead of the nixos-26.05
# stable channel, which lags far behind upstream Zed releases.
{ nixpkgs-zed }:

final: prev: {
  zed-editor =
    nixpkgs-zed.legacyPackages.${prev.stdenv.hostPlatform.system}.zed-editor;
}
