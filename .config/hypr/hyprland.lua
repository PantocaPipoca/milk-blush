-- Hyprland config (Debian 13, Hyprland 0.55)
-- Same binds and behaviour as the Arch config, with a GNOME 48 style look:
-- light apps, black top bar, rounded windows, soft shadows and a soft red accent.
-- Wiki for this version: https://wiki.hypr.land/0.55.0/


----------------
---- COLOURS ----
----------------

local accent      = "rgba(e05a6bee)"
local accentLight = "rgba(ec8f9aee)"
local inactive    = "rgba(00000022)"


------------------
---- MONITORS ----
------------------

-- DP-2 is the main monitor in front, DP-1 is on its right
hl.monitor({
    output   = "DP-2",
    mode     = "2560x1440@200",
    position = "0x0",
    scale    = 1,
})

hl.monitor({
    output   = "DP-1",
    mode     = "2560x1440@200",
    position = "2560x0",
    scale    = 1,
})

-- Virtual monitor for remote access (Sunshine) when the real monitors are off
hl.monitor({
    output   = "REMOTE",
    mode     = "2560x1440@60",
    position = "auto",
    scale    = 1,
})

-- L1 to L10 are workspaces 1 to 10 on DP-2, R1 to R10 are 11 to 20 on DP-1
for i = 1, 10 do
    hl.workspace_rule({ workspace = tostring(i),      monitor = "DP-2", default = (i == 1) })
    hl.workspace_rule({ workspace = tostring(i + 10), monitor = "DP-1", default = (i == 1) })
end

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "nautilus"
local menu        = "fuzzel"
local code        = "code"
local browser     = "firefox-esr"


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function ()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("swaync")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("wl-paste --watch cliphist store")

    -- Sunshine (remote access) needs the Wayland session variables to capture the screen
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY HYPRLAND_INSTANCE_SIGNATURE XDG_CURRENT_DESKTOP && systemctl --user restart sunshine")

    -- Apps on the right monitor: Spotify on R1, Discord on R2, KeePassXC on R3
    hl.exec_cmd("spotify",                         { workspace = "11 silent" })
    hl.exec_cmd("flatpak run dev.vencord.Vesktop", { workspace = "12 silent" })
    hl.exec_cmd("keepassxc",                       { workspace = "13 silent" })
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_THEME", "Adwaita")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- NVIDIA (RTX 5060)
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("NVD_BACKEND", "direct")

-- Electron apps (Vesktop, VS Code) run natively on Wayland
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,

        border_size = 2,

        col = {
            active_border   = { colors = { accentLight, accent }, angle = 45 },
            inactive_border = inactive,
        },

        resize_on_border = true,
        allow_tearing    = false,

        layout = "dwindle",
    },

    decoration = {
        -- GNOME windows use 12px corners
        rounding       = 12,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        -- Large, soft and light shadow, like libadwaita windows
        shadow = {
            enabled        = true,
            range          = 18,
            render_power   = 3,
            color          = 0x30000000,
            color_inactive = 0x1a000000,
        },

        blur = {
            enabled  = true,
            size     = 6,
            passes   = 2,
            vibrancy = 0.17,
        },

        dim_inactive = false,
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        -- Light grey behind everything, close to the GNOME light background
        background_color        = 0xffdeddda,
    },
})

-- Smooth GNOME style motion: things ease out, nothing bounces
hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1},  {0.32, 1} } })
hl.curve("gnome",        { type = "bezier", points = { {0.25, 1},  {0.5, 1}  } })
hl.curve("linear",       { type = "bezier", points = { {0, 0},     {1, 1}    } })
hl.curve("almostLinear", { type = "bezier", points = { {0.5, 0.5}, {0.75, 1} } })

hl.animation({ leaf = "global",        enabled = true, speed = 8,   bezier = "gnome" })
hl.animation({ leaf = "border",        enabled = true, speed = 4,   bezier = "easeOutQuint" })

hl.animation({ leaf = "windows",       enabled = true, speed = 3.5, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 3,   bezier = "easeOutQuint", style = "popin 92%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.8, bezier = "linear",       style = "popin 92%" })

hl.animation({ leaf = "fade",          enabled = true, speed = 2.5, bezier = "almostLinear" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.8, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.5, bezier = "almostLinear" })

hl.animation({ leaf = "layers",        enabled = true, speed = 3,   bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 3,   bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5, bezier = "linear",       style = "fade" })

-- GNOME slides between workspaces
hl.animation({ leaf = "workspaces",    enabled = true, speed = 3.5, bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 3.5, bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 3.5, bezier = "easeOutQuint", style = "slide" })

hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 5,   bezier = "easeOutQuint" })


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout = "us",

        follow_mouse = 1,

        sensitivity   = -0.5,
        accel_profile = "flat",
    },
})

hl.device({
    name          = "razer-razer-basilisk-v3-pro-1",
    sensitivity   = -0.3,
    accel_profile = "flat",
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod    = "SUPER"
local mainHotkey = "ALT + SHIFT"

-- Apps
hl.bind(mainHotkey .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind("F12",                hl.dsp.exec_cmd(terminal))
hl.bind(mainHotkey .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainHotkey .. " + V", hl.dsp.exec_cmd(code))
hl.bind(mainHotkey .. " + F", hl.dsp.exec_cmd(browser))
hl.bind("ALT + SPACE",        hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P",    hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/pomo-toggle"))

-- Session
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd('loginctl terminate-session "$XDG_SESSION_ID"'))

-- Tools
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd('grim -g "$(slurp -d)" - | wl-copy'))
hl.bind(mainMod .. " + V",         hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + N",         hl.dsp.exec_cmd("swaync-client -t -sw"))

-- Windows
hl.bind("ALT + F4",        hl.dsp.window.close())
hl.bind("ALT + V",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

hl.bind("ALT + left",  hl.dsp.focus({ direction = "left" }))
hl.bind("ALT + right", hl.dsp.focus({ direction = "right" }))
hl.bind("ALT + up",    hl.dsp.focus({ direction = "up" }))
hl.bind("ALT + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Workspaces
-- Alt + number goes to the front monitor (L), Alt + Ctrl + number to the right monitor (R).
-- Adding Shift moves the active window there instead.
for i = 1, 10 do
    local key = i % 10

    hl.bind("ALT + " .. key,              hl.dsp.focus({ workspace = i }))
    hl.bind(mainHotkey .. " + " .. key,   hl.dsp.window.move({ workspace = i }))

    hl.bind("ALT + CTRL + " .. key,         hl.dsp.focus({ workspace = i + 10 }))
    hl.bind("ALT + CTRL + SHIFT + " .. key, hl.dsp.window.move({ workspace = i + 10 }))
end

hl.bind("ALT + mouse_down", hl.dsp.focus({ workspace = "m+1" }))
hl.bind("ALT + mouse_up",   hl.dsp.focus({ workspace = "m-1" }))

-- Media keys
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true })

hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Small dialogs float in the middle, like on GNOME
hl.window_rule({
    name  = "float-dialogs",
    match = { class = "^(org\\.pulseaudio\\.pavucontrol|pavucontrol|blueman-manager|nm-connection-editor)$" },

    float = true,
})

-- Apps open on fixed workspaces (L1 = 1, L2 = 2, R1 = 11, R2 = 12, R3 = 13, R4 = 14)
hl.window_rule({
    name  = "firefox-workspace",
    match = { class = "^firefox-esr$" },
    workspace = "1",
})

hl.window_rule({
    name  = "kitty-workspace",
    match = { class = "^kitty$" },
    workspace = "2",
})

-- VS Code has used both class names across versions
hl.window_rule({
    name  = "vscode-workspace",
    match = { class = "^(code|com\\.microsoft\\.VSCode)$" },
    workspace = "2",
})

-- Spotify only sets its class after the window opens, so match the first title too
hl.window_rule({
    name  = "spotify-workspace",
    match = { class = "^[Ss]potify$" },
    workspace = "11",
})

hl.window_rule({
    name  = "spotify-title-workspace",
    match = { initial_title = "^Spotify( Premium| Free)?$" },
    workspace = "11",
})

hl.window_rule({
    name  = "vesktop-workspace",
    match = { class = "^dev\\.vencord\\.Vesktop$" },
    workspace = "12",
})

hl.window_rule({
    name  = "keepassxc-workspace",
    match = { class = "^org\\.keepassxc\\.KeePassXC$" },
    workspace = "13",
})

-- Pomodoro timer, opened by pomo-toggle or the pomo shell function
hl.window_rule({
    name  = "pomo-workspace",
    match = { class = "^pomo$" },
    workspace = "14",
})
