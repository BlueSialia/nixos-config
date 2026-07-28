{ pkgs, lib, ... }:

let
  steamLibrarySetup = pkgs.writeShellApplication {
    name = "steam-library-setup";
    text = ''
      set -euo pipefail

      VDF_FILE="$HOME/.local/share/Steam/steamapps/libraryfolders.vdf"

      # Create steamapps directories only if the mount points actually exist
      # (don't create local directories that would shadow the mounts)
      for p in /mnt/fast /mnt/slow; do
          if [ -d "$p" ]; then
              mkdir -p "$p/steamapps"
          fi
      done

      # If VDF doesn't exist yet, Steam hasn't been launched — nothing to do
      if [ ! -f "$VDF_FILE" ]; then
          echo "Steam libraryfolders.vdf not found, skipping setup (Steam will create it on first launch)"
          exit 0
      fi

      # Check which desired paths are already configured
      missing=()
      for p in /mnt/fast /mnt/slow; do
          if ! grep -q '"path"[[:space:]]*"'"$p"'"' "$VDF_FILE"; then
              missing+=("$p")
          fi
      done

      if [ "''${#missing[@]}" -eq 0 ]; then
          echo "All Steam library folders already configured"
          exit 0
      fi

      # Find highest existing library entry index.
      # Library entries look like: \t"0"  (tab, quoted integer, nothing else on the line)
      max_idx=$(grep $'^\t"[0-9][0-9]*"$' "$VDF_FILE" | grep -o '[0-9]*' | sort -n | tail -1)
      if [ -z "$max_idx" ]; then
          max_idx=0
      fi

      # Locate the final closing brace — the one that closes the "libraryfolders" block.
      # The file always ends with this brace (possibly with trailing whitespace).
      last_brace=$(grep -n '^[[:space:]]*}[[:space:]]*$' "$VDF_FILE" | tail -1 | cut -d: -f1)

      if [ -z "$last_brace" ]; then
          echo "Error: unexpected libraryfolders.vdf structure — could not find closing brace"
          exit 1
      fi

      # Build the new file: everything before the last brace, then the new entries,
      # then the last brace and everything after.
      tmpfile=$(mktemp)
      idx=$((max_idx + 1))
      {
          head -n $((last_brace - 1)) "$VDF_FILE"
          for p in "''${missing[@]}"; do
              printf '\t"%s"\n' "$idx"
              printf '\t{\n'
              printf '\t\t"path"\t\t"%s"\n' "$p"
              printf '\t\t"label"\t\t""\n'
              printf '\t\t"contentid"\t\t"-1"\n'
              printf '\t\t"totalsize"\t\t"0"\n'
              printf '\t\t"update_clean_bytes_tally"\t\t"0"\n'
              printf '\t\t"time_last_update_verified"\t\t"0"\n'
              printf '\t\t"apps"\n'
              printf '\t\t{\n'
              printf '\t\t}\n'
              printf '\t}\n'
              idx=$((idx + 1))
          done
          tail -n +"$last_brace" "$VDF_FILE"
      } > "$tmpfile"

      mv "$tmpfile" "$VDF_FILE"
      echo "Added Steam library folders: ''${missing[*]}"
    '';
  };
in
{
  home.activation.ensureSteamLibraryFolders = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    $DRY_RUN_CMD ${steamLibrarySetup}/bin/steam-library-setup
  '';
}
