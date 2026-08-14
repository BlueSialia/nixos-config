# Shared nixpkgs configuration used by both the NixOS system
# and the standalone Home Manager config, so both see identical packages.
{
  nixpkgs.config = {
    # Brother HL-1210W printer driver (cups-brother-hl1210w) is unfree.
    allowUnfree = true;

    # bitwarden-desktop (both the pinned 2025.12.1 and current nixpkgs builds)
    # depends on Electron 39.8.10, which is EOL and marked insecure.
    # Remove once nixpkgs ships bitwarden on a supported Electron.
    permittedInsecurePackages = [
      "electron-39.8.10"
    ];
  };
}
