# NixOS Configuration

Declarative, modular, reproducible workstation configuration.

```sh
nh os switch .#unblue-nixos
nh home switch . -c bluesialia
```

---

## Bootstrap

On a fresh NixOS install, `nh` isn't available yet. First-time setup:

```sh
# 1. Install NixOS from the ISO, then clone this repo
git clone <repo-url> ~/Projects/workstation && cd ~/Projects/workstation
# 2. Generate hardware config for the new machine
sudo nixos-generate-config --show-hardware-config > hosts/<hostname>/hardware-configuration.nix
# 3. Create hosts/<hostname>/configuration.nix (copy from an existing host)
# 4. Add the host to flake.nix → nixosConfigurations
# 5. Initial rebuild
sudo nixos-rebuild switch --extra-experimental-features nix-command flakes --flake .#<hostname>
home-manager switch --extra-experimental-features nix-command flakes --flake .#<username>
# 6. From now on, use the shortcuts above
```

---

# Philosophy

* Declarative — no manual state outside this repository
* Modular — one concern per file, `default.nix` as import aggregator
* Reproducible — hardware quirks are the only per-machine variance
* Version controlled — the whole system has a git history

If something must be configured manually more than once, it should become declarative.

---

# Repository structure

```
├── flake.nix              # nixos-26.05 + home-manager
├── hosts/                 # Machine-specific: hardware, boot, hostname, user
├── modules/               # Reusable NixOS modules (system-level)
│   ├── audio/             #   PipeWire, WirePlumber
│   ├── core/              #   Nix settings, system packages
│   ├── desktop/           #   Plasma
│   ├── gaming/            #   Steam, gamemode, gamescope, mangohud
│   ├── hardware/          #   NVIDIA, storage, bluetooth
│   ├── networking/        #   NetworkManager, firewall, Sunshine
│   ├── services/          #   OpenSSH
│   └── virtualization/    #   Docker
├── home/                  # Home Manager (user-level)
│   └── bluesialia/
│       ├── core/          #   Session variables
│       ├── desktop/       #   GUI apps (audio, media, apps)
│       ├── development/   #   mise, dev CLI tools
│       ├── gaming/        #   Emulators, launchers
│       └── shell/         #   bash, git, ssh, CLI tools, aliases
└── lib/                   # Shared Nix helper functions
```

### Where things go

| Layer | What |
|---|---|
| **NixOS (`modules/`)** | System services, daemons, 32-bit libs, firewall rules, hardware |
| **Home Manager (`home/`)** | GUI apps, CLI tools, shell config, dotfiles, user env vars |

Ask before adding: *Is it a service or a user app? Is there already a module for this? Can it be reused on another machine?*

---

# Software preferences

* **Rust-first** for CLI tools — replace classic tools where a mature Rust alternative exists
* **English-friendly aliases** — `compress`/`extract`, `search`, `bench`, `howto`, `cheat`, `clean`, `disk`, `http`, `json`, `yaml`, `lines`, `ports`, `monitor`, `serve`, `download`, `localip`, `publicip`
* **`mise`** manages language runtimes (Rust, Node, Deno, Python, Java, Kotlin, Bun, Go) — NixOS handles system packages, mise handles dev toolchains
* **Firefox** as the browser, **Zed** as the editor
* **Bitwarden** for passwords and SSH agent — no plaintext secrets in `~/.ssh`

### Audio

* PipeWire + WirePlumber, PulseAudio disabled, JACK enabled for MIDI
* Four virtual sinks: `Default`, `Media`, `Copyright`, `Communications`
* Two virtual sources: `Default Mic`, `Comms Mic`
* DSP via PipeWire filter-chains, routing via WirePlumber policy
* Hardware fan-out
* Visual inspection via `qpwgraph`
* MIDI controller → custom daemon for volume/mute/routing control

### Gaming

* Steam with Proton, gamemode, gamescope, mangohud, goverlay, protonup-qt
* Launchers: Heroic (Epic/GOG), Lutris (Battle.net/EA), Prism Launcher (Minecraft)
* Emulators: Cemu (Wii U), Citron (Switch), Azahar (3DS)

### Remote access

* Sunshine (server) + Moonlight (client) for game streaming
* OpenSSH always enabled

### Display

NVIDIA proprietary drivers, modesetting, multiple monitors, 4K, high refresh rate, VRR.

### Security

Firewall enabled (deny incoming). Ports opened per-service (Steam, Sunshine). No secrets in git.

---

# Software sources

Preference order:
1. Official nixpkgs
2. Official overlays
3. Building from source — only with documented justification

Avoid unmaintained overlays and random third-party repos.
