{
  programs.fish = {
    enable = true;

    shellAbbrs = import ./aliases.nix;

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

  # Starship prompt
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      format = "$all";
    };
  };
}
