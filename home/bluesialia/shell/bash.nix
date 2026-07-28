{
  programs.bash = {
    enable = true;

    shellAliases = {
      # -- Classic tools replaced by Rust alternatives --
      cat = "bat";
      du = "dust";
      grep = "rg";
      jq = "jaq";
      ll = "eza -lah";
      ls = "eza";
      ps = "procs";
      sed = "sd";
      top = "btm";
      tree = "eza --tree";

      # -- English-friendly --
      bench = "hyperfine";
      cheat = "navi";
      clean = "kondo";
      disk = "dust";
      download = "curl -LO";
      howto = "tldr";
      http = "xh";
      json = "jaq";
      lines = "tokei";
      localip = "ip -br a";
      monitor = "btm";
      ports = "ss -tlnp";
      publicip = "curl -s ifconfig.me";
      search = "rg";
      serve = "python3 -m http.server";
      yaml = "jaq --from yaml --to yaml";

      # -- Navigation --
      ".." = "cd ..";
      "..." = "cd ../..";
    };

    initExtra = ''
      eval "$(zoxide init bash)"

      # ouch wrappers
      compress() { ouch compress "$@"; }
      extract() { ouch decompress "$@"; }
      peek() { ouch list "$@"; }

      # Pretty-print PATH
      showpath() { echo "''${PATH}" | tr ':' '\n'; }

      # Sorted environment
      envs() { env | sort; }
    '';
  };

  programs.zoxide.enable = true;
}
