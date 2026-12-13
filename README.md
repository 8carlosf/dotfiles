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

Same as the minimal layer:

```bash
curl -fsSL https://raw.githubusercontent.com/8carlosf/dotfiles/master/bash/.bashrc -o ~/.bashrc
curl -fsSL https://raw.githubusercontent.com/8carlosf/dotfiles/master/vim-minimal/.vimrc -o ~/.vimrc
```

## Day to day

- `mise run sync`: apply the saved layer, then remove brew formulae and casks that are no longer declared. It lists what it would remove and asks first; prune only removes casks mise installed itself.
- `mise run brew-search <query>`: search Homebrew formulae and casks without brew; prints lines to paste into [mise.desktop.toml](mise.desktop.toml)
- `mise bootstrap dotfiles status`: what is linked
- New config: put it under `<app>/` keeping its path from `~`, and add a line to `[dotfiles]`
- Global CLI tools (uv, difftastic, …) are in [mise/.config/mise/config.toml](mise/.config/mise/config.toml)
- The wallpaper used everywhere is in [wallpaper/](wallpaper/)
