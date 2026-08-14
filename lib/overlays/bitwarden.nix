# Pin bitwarden-desktop to the latest 2025 release (2025.12.1)
# instead of the current 2026.x version from nixos-26.05.
{ nixpkgs-bitwarden }:

final: prev: {
  bitwarden-desktop =
    nixpkgs-bitwarden.legacyPackages.${prev.stdenv.hostPlatform.system}.bitwarden-desktop;
}
