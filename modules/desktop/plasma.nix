{
  services.xserver.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  services.desktopManager.plasma6.enable = true;

  # Dark theme for both Plasma and GTK apps
  qt = {
    enable = true;
    platformTheme = "kde";
    style = "breeze";
  };

  services.xserver.xkb = {
    layout = "es";
    variant = "";
  };

  console.keyMap = "es";

  services.printing.enable = true;
}
