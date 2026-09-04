{ config, ... }:

{
  home.activation.mangohudSymlinks = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p "$HOME/.config/MangoHud"
    ln -sf "${config.home.homeDirectory}/Projects/nixos-config/home/bluesialia/dotfiles/mangohud/MangoHud.conf" "$HOME/.config/MangoHud/MangoHud.conf"
  '';
}
