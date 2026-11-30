-- ===================================================================
-- Hyprland Config - Minimal
-- ===================================================================

-- ===================================================================
-- MONITORS
-- ===================================================================

-- BenQ EX3203R - 2560x1440 @ 144Hz
hl.monitor({ output = "desc:BNQ BenQ EX3203R PCL01376019", mode = "2560x1440@144", position = "0x0", scale = "1" })

-- Fallback for any other monitor
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "1" })

-- ===================================================================
-- VARIABLES
-- ===================================================================

local terminal = "alacritty"
local menu = "rofi -show drun"
local fileManager = "dolphin"

-- Colors (Minimal dark - matches i3)
local bg = "rgb(0a0a0a)"
local accent = "rgb(5f875f)"
local border = "rgb(303030)"

-- ===================================================================
-- AUTOSTART
-- ===================================================================

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("waybar")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("dunst")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

    -- Workspace apps
    hl.exec_cmd("alacritty -e zsh -c 'fastfetch; exec zsh'", { workspace = "1 silent" })
    hl.exec_cmd("alacritty -e btop", { workspace = "1 silent" })
    hl.exec_cmd("cursor", { workspace = "3 silent" })
    hl.exec_cmd("alacritty -e zsh -c 'tmux attach || tmux'", { workspace = "4 silent" })
end)

-- ===================================================================
-- ENVIRONMENT
-- ===================================================================

hl.env("XCURSOR_SIZE", "24")

-- ===================================================================
-- LOOK AND FEEL
-- ===================================================================

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = { top = 5, right = 10, bottom = 10, left = 10 },
        border_size = 2,
        col = {
            active_border = accent,
            inactive_border = border,
        },
        layout = "dwindle",
    },

    decoration = {
        rounding = 4,
        shadow = { enabled = false },
        blur = { enabled = false },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
        force_split = 2,
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },

    input = {
        kb_layout = "us",
        follow_mouse = 1,
        mouse_refocus = false,
        sensitivity = 0.35,
        accel_profile = "flat",
    },

    cursor = {
        no_hardware_cursors = 1,
    },
})

hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "default", style = "popin 95%" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "default", style = "fade" })

-- ===================================================================
-- KEYBINDINGS
-- ===================================================================

local mainMod = "SUPER"

-- Apps
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("pavucontrol"))

-- Screenshot
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.exec_cmd("flameshot gui"))

-- Lock screen
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd("hyprlock"))

-- Window management
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + SHIFT + Space", hl.dsp.window.float({ action = "toggle" }))

-- Focus / move windows (vim-keys)
local dirs = { H = "left", J = "down", K = "up", L = "right" }
for key, dir in pairs(dirs) do
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = dir }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = dir }))
end

-- Volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +5%"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -5%"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"), { locked = true, repeating = true })

-- Workspaces
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    if i < 10 then -- SUPER+SHIFT+0 is the screenshot bind
        hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
    end
end

-- Hyprland controls
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload && killall waybar; waybar &"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exit())

-- Resize mode
hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
    hl.bind("H", hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { repeating = true })
    hl.bind("J", hl.dsp.window.resize({ x = 0, y = 20, relative = true }), { repeating = true })
    hl.bind("K", hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { repeating = true })
    hl.bind("L", hl.dsp.window.resize({ x = 20, y = 0, relative = true }), { repeating = true })
    hl.bind("Return", hl.dsp.submap("reset"))
    hl.bind("Escape", hl.dsp.submap("reset"))
end)

-- Mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- ===================================================================
-- WINDOW RULES
-- ===================================================================

hl.window_rule({ name = "float-pavucontrol", match = { class = "^(pavucontrol)$" }, float = true })
hl.window_rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })

-- Transparency
hl.window_rule({ name = "cursor-opacity", match = { class = "^(Cursor)$" }, opacity = "0.95 0.90" })

-- Workspace assignments
hl.window_rule({ name = "cursor-workspace", match = { class = "^(Cursor)$" }, workspace = "3 silent" })
