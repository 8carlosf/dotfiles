```
┌──────────────────────┐
│╺┳┓┏━┓╺┳╸┏━╸╻╻  ┏━╸┏━┓│
│ ┃┃┃ ┃ ┃ ┣╸ ┃┃  ┣╸ ┗━┓│
│╺┻┛┗━┛ ╹ ╹  ╹┗━╸┗━╸┗━┛│
└──────────────────────┘
```

Dotfiles for macOS, Arch (GNOME) and NixOS, set up with [mise bootstrap](https://mise.jdx.dev/bootstrap.html):

Three layers, picked with `-E`:

| Layer | Command | What | For |
|---|---|---|---|
| [minimal](mise.minimal.toml) | `mise -E minimal bootstrap` | bash, plugin-free vim ([vim-minimal](vim-minimal/.vimrc)); installs nothing | servers |
| [terminal](mise.terminal.toml) | `mise -E terminal bootstrap` | zsh, full vim, git, bash, CLI packages | NixOS |
| [desktop](mise.desktop.toml) | `mise -E terminal,desktop bootstrap` | + apps, App Store, ghostty, mpv, `/etc/pacman.conf`, macOS settings, global CLI tools | macOS, Arch |

[mise.toml](mise.toml) only holds shared settings. Moving a machine up a layer (minimal → terminal) swaps `~/.vimrc` to the full one.

## Setup

1. Package manager:
   - macOS: nothing. mise installs Homebrew formulae and casks itself, without `brew` (`xcode-select --install` covers the rare formula that builds from source). Sign in to the App Store for the `mas:` apps.
   - Arch: `yay`, for AUR packages
   - NixOS: enable flakes (`nix.settings.experimental-features = [ "nix-command" "flakes" ];`)
2. mise and the repo (on NixOS, install mise from nixpkgs instead of the script):

   ```bash
   curl https://mise.run | sh
   git clone --recursive https://github.com/8carlosf/dotfiles ~/dotfiles
   cd ~/dotfiles && ~/.local/bin/mise trust
   ```

3. Preview, then apply, saving the layer so later runs are just `mise bootstrap`:

   ```bash
   mise -E terminal,desktop bootstrap plan
   mise -E terminal,desktop bootstrap --save-env
   ```

   The saved layer lives in `~/.config/mise/miserc.local.toml`, per machine. Existing files at a dotfile target make it stop: move them away, or pass `--force-dotfiles` to replace them (no backup is kept).

4. NixOS: mise doesn't change the login shell there. Set it in `configuration.nix`:
   `programs.zsh.enable = true;` and `users.users.<you>.shell = pkgs.zsh;`
5. Optional, macOS defaults: `bash scripts/.macos`

## Servers without mise

Same as the minimal layer. `.bash_profile` makes login shells (SSH) read `.bashrc`; it replaces any existing one, and once it exists bash no longer reads `~/.profile`:

```bash
curl -fsSL https://raw.githubusercontent.com/8carlosf/dotfiles/master/bash/.bashrc -o ~/.bashrc
curl -fsSL https://raw.githubusercontent.com/8carlosf/dotfiles/master/bash/.bash_profile -o ~/.bash_profile
curl -fsSL https://raw.githubusercontent.com/8carlosf/dotfiles/master/vim-minimal/.vimrc -o ~/.vimrc
```

## Updating

Everything is `"latest"`, so updating means upgrading what's installed. One command does it all:

```bash
mise run update
```

`mise run update --dry-run` (or `-n`) lists what would be updated without changing anything; on Arch that needs `checkupdates` from `pacman-contrib`. The task runs these steps in order; run one on its own to update just that part:

| Step | Command |
|---|---|
| Arch system, incl. AUR (Arch only: it can't upgrade some packages alone) | `yay -Syu` |
| mise itself | `mise self-update` |
| Declared packages: brew formulae, casks, App Store apps, nix | `mise bootstrap packages upgrade` (add `--dry-run` to preview) |
| Global CLI tools ([global config](mise/.config/mise/config.toml)) | `mise upgrade` |

The last three are what `mise bootstrap --self-update --upgrade` does in one go.

Notes:

- Apps that update themselves (most casks: Ghostty, Chrome, VSCodium, …) are left to do so; mise only replaces one when it's older than the cask and not running.
- **3-day delay:** mise itself and the CLI tools only move to releases at least 3 days old (`minimum_release_age` in the global config), so a compromised release has time to be caught. Override once with `mise upgrade --minimum-release-age 0s`. There's no such delay for brew, casks, the App Store, pacman, AUR or nix: they always install the version their catalogue currently lists.

## Day to day

- `mise run help`: list these tasks with their descriptions
- `mise run sync`: apply the saved layer, then remove what you took out of the config. It lists what it would remove and asks first (`--dry-run` / `-n` only lists), and never removes a package something else still needs. To uninstall something, comment its line out (or delete it):
  - macOS: brew formulae no longer declared, and casks mise installed itself
  - Arch: packages whose `pacman:`, `aur:` or unprefixed line is commented out (unprefixed lines use their `names.pacman` name)
  - NixOS: nothing; `nixos-rebuild` manages system packages
- `mise run brew-search <query>`: search Homebrew formulae and casks without brew; prints lines to paste into [mise.desktop.toml](mise.desktop.toml)
- `mise bootstrap dotfiles status`: what is linked
- New config: put it under `<app>/` keeping its path from `~`, and add a line to `[dotfiles]`
- Global CLI tools (uv, difftastic, …) are in [mise/.config/mise/config.toml](mise/.config/mise/config.toml)
- The wallpaper used everywhere is in [wallpaper/](wallpaper/)
