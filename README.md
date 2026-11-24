# Thetricyrtis CachyOS Dotfiles

Personal CachyOS dotfiles managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Contents

- **Desktop:** Niri, Hyprland, Waybar, SwayNC, Wofi
- **Terminal:** Kitty, Fish, Starship, Fastfetch, FZF
- **Tools:** Micro, Zed, Superfile
- **Media:** MPV, CAVA, Kew
- **Theming:** Wallust
- **Extras:** Scripts, assets, wallpapers

## Installation

```bash
git clone https://github.com/thetricyrtis/thetricyrtis-cachyos-dotfiles.git
cd ~/thetricyrtis-cachyos-dotfiles
stow */
```

Install individual packages:

```bash
stow fish kitty niri waybar
```


## Notes

- Personal configuration and backup repository.
- Managed with GNU Stow.
- Some configurations require additional dependencies.
