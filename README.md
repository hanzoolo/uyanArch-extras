# uyanArch · Extras

The small configs that finish [uyanArch](https://github.com/hanzoolo/uyanArch): the shell, the terminal, notifications, the launcher, and the startup info box.

![foot with the startup info box and prompt](docs/screenshots/terminal.png)

<p align="center">
  <img src="docs/screenshots/launcher.png" width="62%" alt="rofi app launcher">
  <img src="docs/screenshots/notifications.png" width="34%" alt="mako notifications">
</p>

*Real captures with demo data. The terminal's logo, info box and prompt can be redesigned in [uyanArch-settings](https://github.com/hanzoolo/uyanArch-settings) › Terminal.*

## Why I made it

So the small everyday pieces (terminal, notifications, launcher) match the rest of the desktop and change with it when I switch looks.

## What's here

| `fish/` | fish shell: a git-aware two-line prompt, abbreviations, and design values (`conf.d/terminal-design.fish`) that the Settings terminal designer edits |
| `foot/` | foot terminal: font, padding and colours (recoloured by the theme engine) |
| `fastfetch/` | the info box shown when a terminal opens, and the startup logos (plain text art, swappable) |
| `mako/` | notifications: themed colours, do-not-disturb mode, and a `notify-hook` for quote notifications |
| `rofi/` | app launcher (SUPER+Space), clipboard picker and the small menus |
| `gtk-3.0/`, `gtk-4.0/` | the dark colour set GTK apps use (the theme engine rewrites it per look) |

## Install

```sh
git clone https://github.com/hanzoolo/uyanArch-extras
cd uyanArch-extras
./install.sh             # backs up your existing fish/foot/mako/rofi/fastfetch/gtk files first
chsh -s /usr/bin/fish    # optional: make fish your login shell
```

Packages: `fish foot mako rofi fastfetch adw-gtk-theme ttf-jetbrains-mono-nerd`. Set the GTK theme once:

```sh
gsettings set org.gnome.desktop.interface gtk-theme adw-gtk3-dark
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
```

SUPER+SHIFT+Enter opens a terminal without the logo, once. Turn the box off for good in Settings › Terminal, or set `td_show_box` to `no` in `fish/conf.d/terminal-design.fish`.

## Uninstall

```sh
./uninstall.sh
```

## License

MIT, see [LICENSE](LICENSE).
