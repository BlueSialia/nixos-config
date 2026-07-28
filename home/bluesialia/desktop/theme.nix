{ config, pkgs, ... }:

{
  # Cursor theme — Oreo Blue
  home.pointerCursor = {
    package = pkgs.oreo-cursors-plus;
    name = "oreo_blue_cursors";
    size = 24;
    gtk.enable = true;
  };

  # GTK theme — Breeze Dark for cohesive look with Plasma
  gtk = {
    enable = true;
    theme = {
      name = "Breeze-Dark";
      package = pkgs.kdePackages.breeze-gtk;
    };
    iconTheme = {
      name = "breeze-dark";
      package = pkgs.kdePackages.breeze-icons;
    };
  };

  # Plasma-specific settings — these config files are what Plasma actually reads.
  # home.pointerCursor only sets XDG cursor, which Plasma ignores.
  home.activation.plasmaSettings = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    KW=${pkgs.kdePackages.kconfig}/bin/kwriteconfig6

    # Global theme — Breeze Dark (not just Breeze with dark colors)
    $KW --file kdeglobals --group KDE --key LookAndFeelPackage org.kde.breezedark.desktop

    # Cursor
    $KW --file kcminputrc --group Mouse --key cursorTheme oreo_blue_cursors
    $KW --file kcminputrc --group Mouse --key cursorSize 24

    # Pointer acceleration — disabled
    $KW --file kcminputrc --group Mouse --key XLbInptAccelEnabled false

    # Screen lock — 15 minutes, 30 second grace before password required
    $KW --file kscreenlockerrc --group Daemon --key Autolock true
    $KW --file kscreenlockerrc --group Daemon --key Timeout 15
    $KW --file kscreenlockerrc --group Daemon --key LockGrace 30000

    # Region formats — Spanish numbers/currency/measurements, ISO 8601 time (en_DK locale)
    $KW --file plasma-localerc --group Formats --key LANG en_US.UTF-8
    $KW --file plasma-localerc --group Formats --key LC_NUMERIC es_ES.UTF-8
    $KW --file plasma-localerc --group Formats --key LC_TIME en_DK.UTF-8
    $KW --file plasma-localerc --group Formats --key LC_MONETARY es_ES.UTF-8
    $KW --file plasma-localerc --group Formats --key LC_MEASUREMENT es_ES.UTF-8
    $KW --file plasma-localerc --group Formats --key LC_PAPER es_ES.UTF-8
    $KW --file plasma-localerc --group Formats --key LC_NAME es_ES.UTF-8
    $KW --file plasma-localerc --group Formats --key LC_ADDRESS es_ES.UTF-8
    $KW --file plasma-localerc --group Formats --key LC_TELEPHONE es_ES.UTF-8
    $KW --file plasma-localerc --group Formats --key LC_IDENTIFICATION es_ES.UTF-8
  '';
}
