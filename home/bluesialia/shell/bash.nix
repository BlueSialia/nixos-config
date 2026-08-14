{
  programs.bash = {
    enable = true;

    shellAliases = import ./aliases.nix;

    initExtra = ''
      # ouch wrappers
      compress() { ouch compress "$@"; }
      extract() { ouch decompress "$@"; }
      peek() { ouch list "$@"; }

      # Pretty-print PATH
      showpath() { printf '%s\n' "''${PATH}" | tr ':' '\n'; }

      # Sorted environment
      envs() { env | sort; }
    '';
  };

  programs.zoxide.enable = true;
}
