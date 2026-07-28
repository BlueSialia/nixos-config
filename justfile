# Check code quality: lint, dead code, formatting
check:
    statix check .
    deadnix .
    nixfmt --check .

# Auto-format all Nix files
fmt:
    nixfmt **/*.nix

# Rebuild the system
switch:
    nh os switch .#unblue-nixos

# Rebuild home-manager only
home:
    nh home switch . -c bluesialia
