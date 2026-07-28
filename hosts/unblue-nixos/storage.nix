{
  fileSystems."/mnt/fast" = {
    device = "fast";
    fsType = "virtiofs";
  };

  fileSystems."/mnt/slow" = {
    device = "slow";
    fsType = "virtiofs";
  };
}
