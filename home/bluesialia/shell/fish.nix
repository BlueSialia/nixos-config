{
  programs.fish = {
    enable = true;

    shellAbbrs = {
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

    shellInit = ''
      # Disable fish greeting
      set -g fish_greeting
    '';

    functions = {
      compress = {
        body = "ouch compress $argv";
        description = "Compress files with ouch";
      };
      extract = {
        body = "ouch decompress $argv";
        description = "Extract archives with ouch";
      };
      peek = {
        body = "ouch list $argv";
        description = "Peek inside an archive with ouch";
      };
      showpath = {
        body = ''
          printf '%s\n' $PATH
        '';
        description = "Pretty-print PATH";
      };
      envs = {
        body = "env | sort";
        description = "Sorted environment variables";
      };
    };
  };

  programs.zoxide.enable = true;

  # Starship prompt
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      format = "$all";
    };
  };
}
