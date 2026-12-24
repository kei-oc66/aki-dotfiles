# aki-dotfiles

My NixOS setup for game development and everyday use, built with flakes and Home Manager.

![Check flake](https://github.com/kei-oc66/aki-dotfiles/actions/workflows/check.yml/badge.svg)

| | |
|---|---|
| **OS** | NixOS 26.11 |
| **Desktop** | KDE Plasma 6 (Wayland) |
| **Terminal** | kitty, bash, starship |
| **Editors** | [neomacs](https://github.com/eval-exec/neomacs) (Evil mode), Neovim (LazyVim) |
| **Game tools** | Unreal Engine, Unity, Godot, Blender, Krita, Aseprite |

## Layout

```
nix/
  flake.nix        entry point
  hosts/           one folder for each computer
  modules/system/  NixOS modules (boot, desktop, NVIDIA, services)
  modules/home/    Home Manager modules (shell, editors, apps)
  packages/        simple lists of apps
  devshells/       development shells
  users/aki/       my user and Home Manager config
editors/           Emacs and Neovim config
shells/            bash and starship config
terminals/         kitty config
desktop/           rofi and driftwm config
wallpapers/
```

## Hosts

| Host | Status |
|---|---|
| `aki-main` | ASUS laptop, AMD + NVIDIA |
| `aki-work` | work in progress, not in the flake yet |

## My own options

| Option | What it turns on |
|---|---|
| `aki.nvidia.enable` | NVIDIA driver and PRIME offload for my laptop |
| `aki.gamedev.enable` | Godot, Blender, Krita, Aseprite |
| `aki.cli.enable` | fzf, zoxide, bat and other terminal tools |
| `aki.media.enable` | mpv, VLC, OBS, yt-dlp and more |

`aki.nvidia` is a NixOS option, set in `nix/hosts/`. The others are Home Manager options, set in `nix/users/aki/home.nix`.

## Install

> [!WARNING]
> This config is made for my hardware. Don't use my `hardware-configuration.nix`: the disk IDs won't match, and your system may not boot. Also check `nvidia.nix`, `hardware.nix` and `boot.nix`. They have bus IDs, ASUS settings and a disabled Wi-Fi driver that are only right for my laptop.

You need a working NixOS install with a user called `aki`. For another name, change it in `flake.nix` and `users/aki/` first.

1. Clone the repo. It has to be in `~/.aki-dotfiles`, because the config uses this path.

   ```bash
   nix-shell -p git
   git clone https://github.com/kei-oc66/aki-dotfiles ~/.aki-dotfiles
   cd ~/.aki-dotfiles
   ```

2. Replace the hardware file with your own.

   ```bash
   nixos-generate-config --show-hardware-config > nix/hosts/aki-main/hardware-configuration.nix
   ```

3. Build and switch.

   ```bash
   sudo nixos-rebuild switch --flake ~/.aki-dotfiles/nix#aki-main
   ```

The Emacs, rofi and driftwm configs are not linked by Nix yet, so they need to be linked by hand.

## Commands

| Command | What it does |
|---|---|
| `test-rebuild` | Build the system without changing anything |
| `rebuild` | Build the system and switch to it |
| `check-flake` | Check the flake for errors |
| `go-shell <name>` | Open a development shell |
| `gpurun <program>` | Run a program on the NVIDIA card |
| `gomode perf\|balanced\|quiet` | Change the power mode |

A systemd timer updates `flake.lock` every Sunday. It doesn't rebuild the system.

## Development shells

```bash
go-shell zig
```

| Name | For |
|---|---|
| `zig` | Zig |
| `c_cpp` | C and C++ with SDL, raylib and SFML |
| `vulkan` | Vulkan with validation layers |
| `godot_cpp` | Godot in C++ |
| `csharp` | C# and .NET |
| `java` | Java 21 |
| `simple_unreal_shell` | Compiler and clang tools for Unreal projects |
| `unreal_fhs` | FHS environment to build and run Unreal Engine |

## Unreal Engine

The engine has to be in `~/UnrealEngine`. Run `uebuild` and `ueclang` in a folder with a `.uproject` file.

| Command | What it does |
|---|---|
| `unreal [project]` | Start the editor on the NVIDIA card |
| `uebuild` | Build the project |
| `ueclang` | Create `compile_commands.json` for clangd |

They run inside an FHS environment, because Unreal's own programs don't start on plain NixOS.
