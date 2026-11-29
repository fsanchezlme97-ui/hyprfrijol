<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/brand/logo.png">
    <img alt="hyprQ — Productivo · Reproducible · Configurable" src="assets/brand/logo-card.png" width="760">
  </picture>
</p>

# hyprQ (English summary)

hyprQ is a from-scratch shell and rice for **Hyprland ≥ 0.57** (Lua config) built with **Quickshell**: one style, *Math* (Material 3), solid or with frosted-glass transparency, 54 themes, most in dark and light pairs, Spotlight, an AI assistant side panel, web apps, wallpaper picker, widgets, an update center with restore points, screenshots/recording, and its own greetd login. The interface and docs are in Spanish; see [README.md](README.md) for the full guide.

It runs as a **separate session** from the repo folder and never touches `~/.config/hypr`, `~/.config/quickshell` or `~/.config/matugen`.

## Screenshots

Real 1920×1080 captures of hyprQ with the default settings (Oxocarbon palette, Material style) and a [Wallhaven](https://wallhaven.cc/w/3q23od) wallpaper (not bundled). More in the [Spanish README](README.md#capturas).

| | |
|---|---|
| ![Desktop with the archipelago bar](docs/capturas/escritorio.webp) | ![kitty with fastfetch and btop](docs/capturas/terminal.webp) |
| ![Control center](docs/capturas/centro-de-control.webp) | ![Spotlight](docs/capturas/spotlight.webp) |
| ![AI assistant side panel](docs/capturas/asistente-ia.webp) | ![Workspace overview](docs/capturas/vista-general.webp) |

## Install

Works on any distro, including minimal/server installs **without a desktop environment** (no Xorg, no display manager, no audio stack): the installer adds the packages, enables logind/PipeWire/NetworkManager (without silently replacing another network stack) and sets up the session.

```bash
curl -fsSL https://raw.githubusercontent.com/fsanchezlme97-ui/hyprq/main/install/bootstrap.sh | bash
# or
git clone https://github.com/fsanchezlme97-ui/hyprq ~/hyprq && cd ~/hyprq
./install.sh --dry-run   # print the exact commands, change nothing
./install.sh             # packages + services + ~/.local/bin links + "Hyprland (hyprQ)" session
```

Options: `--yes` (non-interactive), `--full` (optional extras too), `--no-deps`, `--no-system`, `--no-session`, `--greeter` / `--greeter-off` (greetd login, restores your previous display manager), `--uninstall [--purge]`, `--migrate`, `--equipo=gpu|cpu|ninguno` (assistant and dictation ready for this machine: a dedicated GPU with 6 GB or more, CPU only for office laptops, or none; detected and asked if omitted). Simulate another distro with `HQ_DISTRO=fedora ./install.sh --dry-run`.

| Distro | Hyprland ≥ 0.57 | Quickshell |
|---|---|---|
| Arch, CachyOS, EndeavourOS, Garuda (Manjaro: testing branch) | official repos | official repos |
| Fedora 44+ | COPR `lionheartp/Hyprland` | same COPR |
| openSUSE Tumbleweed | official repos | OBS `home:AvengeMedia:danklinux` |
| Debian testing (forky) / sid | official repos | official repos |
| Ubuntu 26.04 / 24.04 (Mint, Pop!_OS) | PPA `cppiber/hyprland` | PPA `avengemedia/danklinux` (26.04; build on 24.04) |
| Void | build from source or Nix | official repos |
| Gentoo / NixOS | hyproverlay / `programs.hyprland` | guru / nixpkgs (instructions only) |

RHEL-likes, openSUSE Leap, Debian 13 and Ubuntu 26.10 get everything except Hyprland, with instructions. Third-party repos (COPR, OBS, PPA) are community-maintained, and the installer asks before adding them. Dependency list per distro: [`install/packages.tsv`](install/packages.tsv).

Without a display manager, log in on a TTY and run `hq-session`. To try it inside your current session: `hq-session --nested`.

## Architecture

```
Hyprland (compositor)  ← Lua config in config/hypr/hq
    │  IPC (hyprctl / socket; dispatches are Lua: hl.dsp.…)
Quickshell (shell QML) ← bar, panels, Spotlight, PiP, OSD, notifications, settings, login
    │  qs ipc call …   (shell API used by shortcuts, scripts and AI)
Scripts (bash/python)  ← hq-session, hq-shell, hq-wallpaper, hq-capture…
    │  ~/.local/state/hyprq/  (colors, wallpaper, state)
    │
System services        ← PipeWire, NetworkManager, BlueZ, UPower, greetd…
```

Every feature has a standalone script or command (`hq-wallpaper`, `hq-capture`…). Quickshell is only the visual face. This way the AI, keyboard shortcuts and the terminal all use the same logic.

- Spanish docs and full feature list: [`README.md`](README.md)
- Architecture (Spanish): [`docs/ARQUITECTURA.md`](docs/ARQUITECTURA.md)
- AI assistant docs (Spanish): [`docs/IA.md`](docs/IA.md)
- Script index: [`docs/SCRIPTS.md`](docs/SCRIPTS.md)
- Key bindings: [`docs/BINDS.md`](docs/BINDS.md)
- Troubleshooting: [`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md)

## Development

```bash
./dev/try.sh <view>            # open a view in a nested session and take a screenshot
./dev/lint.sh && ./dev/check.sh # validate bash/python/lua/json and open every view
./dev/perf.sh                  # memory/CPU benchmark
```

See [`docs/ARQUITECTURA.md`](docs/ARQUITECTURA.md) and `dev/DESARROLLO.md` for details.

## Uninstall

```bash
./install.sh --greeter-off        # only if you enabled the greetd login
./install.sh --uninstall          # links, launchers and session entry
./install.sh --uninstall --purge  # also settings, state and cache
```

## License

[MIT](LICENSE).
