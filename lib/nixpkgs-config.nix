# Shared nixpkgs configuration imported by both NixOS and Home Manager.
# The multiple imports are intentional — Nix merges duplicates safely.
{
  nixpkgs.config = {
    allowUnfree = true;

    permittedInsecurePackages = [
      "electron-39.8.10"
    ];
  };
}
