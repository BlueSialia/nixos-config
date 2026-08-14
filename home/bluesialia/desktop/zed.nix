{ config, ... }:

{
  home.activation.zedSymlinks = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p "$HOME/.config/zed"
    ln -sf "${config.home.homeDirectory}/Projects/nixos-config/home/bluesialia/dotfiles/zed/settings.json" "$HOME/.config/zed/settings.json"
    ln -sf "${config.home.homeDirectory}/Projects/nixos-config/home/bluesialia/dotfiles/zed/AGENTS.md" "$HOME/.config/zed/AGENTS.md"
  '';
}
