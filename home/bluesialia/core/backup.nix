{ config, lib, ... }:

{
  home.activation.cleanupStaleBackups = lib.hm.dag.entryBefore [ "checkFilesChanged" ] ''
    $DRY_RUN_CMD find "$HOME" -maxdepth 3 -name "*.hm-backup" -delete 2>/dev/null || true
  '';
}
