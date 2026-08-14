{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./storage.nix

    # Shared nixpkgs config (allowUnfree for the Brother driver, insecure Electron
    # for bitwarden) — the standalone Home Manager config references it too.
    ../../lib/nixpkgs-config.nix

    ../../modules/audio
    ../../modules/core
    ../../modules/desktop
    ../../modules/gaming
    ../../modules/hardware
    ../../modules/networking
    ../../modules/services
    ../../modules/virtualization
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "unblue-nixos";

  time.timeZone = "Europe/Dublin";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.supportedLocales = [
    "en_US.UTF-8/UTF-8"
    "es_ES.UTF-8/UTF-8"
    "en_DK.UTF-8/UTF-8"
    "C.UTF-8/UTF-8"
  ];

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "es_ES.UTF-8";
    LC_IDENTIFICATION = "es_ES.UTF-8";
    LC_MEASUREMENT = "es_ES.UTF-8";
    LC_MONETARY = "es_ES.UTF-8";
    LC_NAME = "es_ES.UTF-8";
    LC_NUMERIC = "es_ES.UTF-8";
    LC_PAPER = "es_ES.UTF-8";
    LC_TELEPHONE = "es_ES.UTF-8";
    LC_TIME = "en_DK.UTF-8";
  };

  # Auto-login for this host only
  services.displayManager.autoLogin = {
    enable = true;
    user = "bluesialia";
  };

  programs.fish.enable = true;

  users.users."bluesialia" = {
    isNormalUser = true;
    description = "Jorge Domínguez Arnáez";
    shell = pkgs.fish;
    extraGroups = [
      "docker"
      "gamemode"
      "networkmanager"
      "wheel"
    ];
  };

  system.stateVersion = "26.05";
}
