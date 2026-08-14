{ lib, pkgs, ... }:

{
  programs.plasma = {
    enable = true;

    workspace.lookAndFeel = "org.kde.breezedark.desktop";

    kscreenlocker = {
      autoLock = true;
      timeout = 15;
    };

    configFile.kscreenlockerrc = {
      Daemon = {
        LockGrace = lib.mkDefault 30000;
      };
    };

    configFile.kcminputrc = {
      Mouse = {
        cursorTheme = lib.mkDefault "oreo_blue_cursors";
        cursorSize = lib.mkDefault 24;
        XLbInptAccelEnabled = lib.mkDefault false;
      };
    };

    configFile.plasma-localerc = {
      Formats = {
        LANG = lib.mkDefault "en_US.UTF-8";
        LC_NUMERIC = lib.mkDefault "es_ES.UTF-8";
        LC_TIME = lib.mkDefault "en_DK.UTF-8";
        LC_MONETARY = lib.mkDefault "es_ES.UTF-8";
        LC_MEASUREMENT = lib.mkDefault "es_ES.UTF-8";
        LC_PAPER = lib.mkDefault "es_ES.UTF-8";
        LC_NAME = lib.mkDefault "es_ES.UTF-8";
        LC_ADDRESS = lib.mkDefault "es_ES.UTF-8";
        LC_TELEPHONE = lib.mkDefault "es_ES.UTF-8";
        LC_IDENTIFICATION = lib.mkDefault "es_ES.UTF-8";
      };
    };
  };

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
}
