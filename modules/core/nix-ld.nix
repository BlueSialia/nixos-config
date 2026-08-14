{ pkgs, ... }:

{
  # nix-ld makes "foreign" dynamically-linked binaries work on NixOS.
  # This is needed for mise-managed runtimes (Rust, Node, Go, etc.).
  programs.nix-ld = {
    enable = true;

    # Libraries that mise-managed binaries commonly link against.
    libraries = with pkgs; [
      glibc # libc.so.6, the dynamic linker
      gcc-unwrapped # libgcc_s.so.1
      zlib # libz.so.1
    ];
  };
}
