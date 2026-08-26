# dotfiles

Personal Arch Linux + Hyprland setup, tracked with a bare git repo directly in `$HOME` ([Arch wiki pattern](https://wiki.archlinux.org/title/Dotfiles#Tracking_dotfiles_directly_with_Git)).

Only hand-maintained overrides are tracked — HyDE-managed stock files stay untracked so framework updates produce no diff. Secrets live in gitignored `~/.secrets` / `~/.gitconfig-private`, sourced at runtime.

## Stack

- [Arch Linux](https://wiki.archlinux.org/title/Arch_Linux) + [Hyprland](https://hyprland.org/) ([HyDE](https://github.com/HyDE-Project/HyDE) framework)
- [kitty](https://sw.kovidgoyal.net/kitty/) + [starship](https://starship.rs/) + bash
- [Neovim](https://neovim.io/) ([LazyVim](https://www.lazyvim.org/))
- btop, cava, mpv, fastfetch

## Restore on a fresh machine

```bash
git clone --bare https://github.com/creamy-ghost/dotfiles.git "$HOME/.dotfiles"
git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME" checkout
pacman -S --needed - < .packages.txt
```

Then install HyDE, and let it regenerate its own managed configs around these overrides.

## Layout

```
.bashrc, .profile          shell entry points
.gitconfig                 git aliases + include for private identity
.config/hypr/custom/       HyDE-agnostic Hyprland overrides (binds, shaders, scripts)
.config/kitty-custom/      kitty config (unmanaged, via KITTY_CONFIG_DIRECTORY)
.config/nvim/              LazyVim config
.config/{btop,cava,fastfetch,mpv,zsh}/
.packages.txt              pacman -Qqe manifest for restore
```

<!-- rice screenshots: retake with static fastfetch user strings before adding -->
