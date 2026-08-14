{ pkgs, ... }:

{
  services.printing = {
    enable = true;
    drivers = [
      pkgs.cups-brother-hl1210w
    ];
  };
}
