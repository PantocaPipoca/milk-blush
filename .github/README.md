# milk-blush

A light Hyprland rice that tries to look like GNOME 48, with a soft pink-red accent on warm paper white. I wanted tiling without giving up how nice GNOME looks, so this is that.

![screenshot](screenshot.png)

Made for **Debian 13 (trixie)** with Hyprland 0.55 from backports. Nothing here is really Debian specific though, so it shouldn't be hard to get it running on Arch or anything else. Package names will just be a bit different.

## What's in here

- **Hyprland** (`hyprland.lua`), the new Lua config. Rounded corners, soft shadows, GNOME-ish animations with no bounce, and 10 workspaces per monitor.
- **Waybar**, a black top bar like GNOME's, with dot workspaces, a clock, a daily schedule, weather, media and a quick settings pill.
- **SwayNC** notifications as light cards with a red strip and a little pink gradient.
- **Fuzzel** as the app launcher and clipboard history picker.
- **Kitty** with the Kaolin Breeze theme and Adwaita Mono.
- **Hyprlock** and **Hyprpaper**.
- **pomo**, a terminal Pomodoro timer that opens in its own window on the second monitor.
- **Spicetify** settings for Spotify (Ziro theme, `red-light` scheme) and VS Code with Kaolin Breeze.

## The schedule and weather thing

These are the two widgets in the bar I actually use every day, so they're easy to make your own.

**Schedule.** The middle of the bar shows what you're supposed to be doing right now, like `(Deep Work)`, and hovering it shows the time range. Out of the box it reads `schedule.example.json`. To use your own, copy it and edit the blocks:

```bash
cp ~/.config/waybar/schedule.example.json ~/.config/waybar/schedule.json
```

Each block has a `start`, an `end` and a `label`. Times are `HH:MM`, and a block ending at `00:00` runs until midnight. Try to cover the whole day, otherwise the widget just stays empty in the gaps.

**Weather.** It uses [wttr.in](https://wttr.in) with monochrome icons so it matches the rest of the bar. With no config it guesses your city from your IP. To pin a city, put its name in a file:

```bash
echo "London" > ~/.config/waybar/weather-location
```

Both of your personal files stay out of git, so you can change them without touching the repo.

## Installing

These are bare repo dotfiles, so the files go straight into your home folder.

```bash
git clone --bare https://github.com/PantocaPipoca/milk-blush.git $HOME/.dotfiles
alias dot='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'
dot config status.showUntrackedFiles no
dot checkout
```

If `checkout` complains that some files already exist (your `.bashrc`, probably), back them up or delete them and run it again.

### Packages

Roughly what you need on Debian 13. Hyprland and friends come from `trixie-backports`.

```bash
sudo apt install -t trixie-backports hyprland hyprpaper hyprlock hyprpolkitagent
sudo apt install waybar fuzzel sway-notification-center kitty \
    cliphist wl-clipboard grim slurp playerctl pavucontrol \
    network-manager-gnome sound-theme-freedesktop curl python3
```

Plus a few other things:

- the **Adwaita Sans** and **Adwaita Mono** fonts, and **Symbols Nerd Font** for the bar icons
- [pomo](https://github.com/Bahaaio/pomo), there's a `.deb` on the releases page
- [Spicetify](https://spicetify.app) with the [Ziro](https://github.com/spicetify/spicetify-themes) theme, then `spicetify config current_theme Ziro color_scheme red-light && spicetify apply`
- the Kaolin themes extension for VS Code

For the light mode and red accent in GTK apps:

```bash
gsettings set org.gnome.desktop.interface color-scheme 'prefer-light'
gsettings set org.gnome.desktop.interface accent-color 'red'
```

### Things you'll want to change

- **Monitors.** Mine are `DP-2` (front) and `DP-1` (right), both 2560x1440 at 200 Hz. Change them at the top of `hyprland.lua` and in the `persistent-workspaces` block of the Waybar config. `hyprctl monitors` tells you yours.
- **NVIDIA.** There are a few NVIDIA environment variables in `hyprland.lua`. Remove them if you're on AMD or Intel.
- **Sunshine.** The autostart has a line for Sunshine (remote desktop) and there's a virtual `REMOTE` monitor. You can delete both if you don't use it.
- **Mouse.** There's a sensitivity rule for my Razer mouse, you can ignore or remove it.
- **Wallpapers.** They aren't in the repo. Put your own in `hyprpaper.conf`, which needs absolute paths.

## Keybinds

It's set up the way I had GlazeWM on Windows, so it leans on Alt.

| Keys | What it does |
|---|---|
| `Alt + 1..0` | Go to workspace 1 to 10 on the main monitor |
| `Alt + Ctrl + 1..0` | Go to workspace 1 to 10 on the second monitor |
| add `Shift` to either | Move the window there instead |
| `Alt + Space` | App launcher |
| `Alt + Shift + T` or `F12` | Terminal |
| `Alt + Shift + F / E / V` | Firefox / Files / VS Code |
| `Alt + F4` | Close window |
| `Alt + V` | Toggle floating |
| `Alt + arrows` | Move focus |
| `Super + P` | Pomodoro timer |
| `Super + V` | Clipboard history |
| `Super + N` | Notification panel |
| `Super + Shift + S` | Screenshot an area to the clipboard |
| `Super + L` | Lock |
| `Super + M` | Log out |

Some apps also open on fixed workspaces (Firefox on 1, terminal and VS Code on 2, Spotify, Discord and KeePassXC on the second monitor). That's all in the window rules at the bottom of `hyprland.lua`, so change it to whatever you use.

## Credits

- Colours from the [Kaolin](https://github.com/ogdenwebb/emacs-kaolin-themes) themes by Ogden Webb
- The look borrows heavily from GNOME and libadwaita
