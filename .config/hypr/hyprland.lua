local terminal = "kitty"
local fileManager = "nemo"

-----------------------
---- COLOR SCHEME ----
-----------------------

local noctalia = require("noctalia")
local colors = noctalia.colors
local shadow = "rgba(1a1a1aee)"

-- Apply noctalia group/color overrides
noctalia.apply_theme()

--------------------
---- CONSTANTS ----
--------------------

local MIN_ZOOM = 1.0
local MAX_ZOOM = 10.0
local ZOOM_TOGGLE_FACTOR = 2.0

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

hl.on("hyprland.start", function()
	-- Cursor
	hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")

	-- Apps
	hl.exec_cmd("noctalia --daemon")
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

	-- Plugins
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")
hl.env("NIXOS_OZONE_WL", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("__GL_THREADED_OPTIMIZATIONS", "0")
hl.env("__NV_PRIME_RENDER_OFFLOAD", "1")

-----------------------
----- PERMISSIONS -----
-----------------------

hl.config({
	decoration = {
		dim_inactive = true,
		dim_around = 0.30,
		dim_special = 0.20,
		dim_strength = 0.1,
	},
})

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 10,

		border_size = 2,

		col = {
			active_border = colors.secondary,
			inactive_border = colors.surface,
		},
		resize_on_border = true,
		allow_tearing = false,
		layout = "dwindle",
	},

	decoration = {
		rounding = 2,
		rounding_power = 30,

		active_opacity = 1,
		inactive_opacity = 0.9,
		shadow = {
			enabled = true,
			range = 4,
			render_power = 6,
			color = shadow,
		},

		blur = {
			enabled = true,
			size = 5,
			passes = 3,
			xray = true,
			vibrancy = 0.17,
			brightness = 1,
			contrast = 0.9,
			noise = 0,
			popups = 0,
			special = 0,
			vibrancy_darkness = 0.5,
		},
	},

	animations = {
		enabled = true,
	},
})

-- Curves
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.15, 1 }, { 0.29, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.25, 0.05 }, { 0.31, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0.24, 0.10 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.18, 0.10 }, { 0.80, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.22, 0 }, { 0.2, 1 } } })
hl.curve("wave", { type = "bezier", points = { { 0.05, 0.35 }, { 0.05, 1.05 } } })
hl.curve("overshot", { type = "bezier", points = { { 0.04, 0.8 }, { 0.3, 1.08 } } })
hl.curve("bounce", { type = "bezier", points = { { 0.05, 0.5 }, { 0.1, 1.1 } } })

-- Animations
hl.animation({ leaf = "global", enabled = true, speed = 1, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.35, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.8, bezier = "easeOutQuint", style = "popin 85%" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.5, bezier = "bounce", style = "popin 70%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.2, bezier = "bounce", style = "popin 60%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.70, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.5, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.60, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 3, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.45, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.75, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.35, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.5, bezier = "overshot" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 2.8, bezier = "overshot", style = "slidefade 10%" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 2.8, bezier = "overshot", style = "slidefade 10%" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 6, bezier = "quick" })

hl.config({
	master = {
		mfact = 0.50,
		new_status = "master",
	},
})

hl.config({
	dwindle = {
		force_split = 0,
		preserve_split = false,
		smart_split = true,
		smart_resizing = true,
		permanent_direction_override = false,
		special_scale_factor = 1,
		split_width_multiplier = 1.0,
		use_active_for_splits = true,
		default_split_ratio = 1.0,
		split_bias = 0,
		precise_mouse_move = false,
	},
})
----------------
----  MISC  ----
----------------

hl.config({
	misc = {
		force_default_wallpaper = 0, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
		disable_splash_rendering = true,
		mouse_move_enables_dpms = true,
		key_press_enables_dpms = true,
	},
})

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		follow_mouse = 1,
		repeat_rate = 55,
		repeat_delay = 390,
		sensitivity = 0.05,
		touchpad = {
			natural_scroll = true,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local ipc = "noctalia msg"

-- Binds for screenshot
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd("hyprshot -m output --output-folder ~/Pictures"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("hyprshot -m window"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprshot -m region --clipboard"))

-- Binds for Other Apps
hl.bind(mainMod .. " + CTRL + N", hl.dsp.exec_cmd("noctalia --daemon"))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(ipc .. " panel-toggle launcher"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(ipc .. " panel-toggle control-center"))
hl.bind(mainMod .. " + comma", hl.dsp.exec_cmd(ipc .. " settings-toggle"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("wlogout"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("brave-origin"))
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind("F11", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + SHIFT + T", function()
	hl.dsp.window.fullscreen_state({ internal = 1, client = 0, action = "set" })
end)
hl.bind(mainMod .. " + CTRL + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("swaync-client -t"))
hl.bind("ALT + TAB", hl.dsp.exec_cmd("noctalia msg window-switcher"))
-- pseudotile
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

-- Exit fullscreen
hl.bind(mainMod .. " + escape", function()
	hl.dsp.window.fullscreen_state({ internal = 0, client = 0, action = "set" })
end)

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Adjust tiling window width/height
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 50, y = 0, relative = true }))
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.resize({ x = -50, y = 0, relative = true }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.resize({ x = 0, y = -50, relative = true }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.resize({ x = 0, y = 50, relative = true }))

-- Swap windows with HJKL (Vim-style)
hl.bind(mainMod .. " + H", hl.dsp.window.swap({ direction = "l" }))
hl.bind(mainMod .. " + L", hl.dsp.window.swap({ direction = "r" }))
hl.bind(mainMod .. " + K", hl.dsp.window.swap({ direction = "u" }))
hl.bind(mainMod .. " + J", hl.dsp.window.swap({ direction = "d" }))

-- Magnifier

local function zoom(offset)
	local current = hl.get_config("cursor.zoom_factor") or MIN_ZOOM
	if offset ~= nil then
		current = current + offset
	elseif current ~= MIN_ZOOM then
		current = MIN_ZOOM
	else
		current = ZOOM_TOGGLE_FACTOR
	end
	current = math.max(MIN_ZOOM, math.min(MAX_ZOOM, current))
	hl.config({ cursor = { zoom_factor = current } })
end

hl.bind("SUPER + Z", zoom)
hl.bind("SUPER + KP_ADD", function()
	zoom(0.5)
end)
hl.bind("SUPER + minus", function()
	zoom(-0.5)
end)

for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys via noctalia
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. " volume-up"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. " volume-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(ipc .. " volume-mute"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(ipc .. " brightness-up"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. " brightness-down"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

hl.window_rule({
	name = "utilities",
	match = {
		class = "nemo|mpd|mpv|nwg-look|GTK settings|file-roller|lstop|kvantum|mission-center|Motrix Next|fcitx5-config-qt",
	},

	float = true,
	size = "980 650",
	center = true,
})

hl.window_rule({
	name = "pavufloat",
	match = {
		class = "pavucontrol|org.pulseaudio.pavucontrol",
	},

	float = true,
	size = "600 400",
	center = true,
})

hl.window_rule({
	name = "davinci-fullscreen",
	match = { class = "^(DavinciResolve)$" },
	fullscreen = true,
})

hl.window_rule({
	name = "brave-windows",
	match = {
		class = "brave-origin",
		title = "Sign in|Signin|OAuth|Connect|Authorize|Pop-up|open",
	},

	float = true,
	size = "500 600",
	center = true,
})

hl.layer_rule({
	match = { namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd)$" },
	no_anim = true,
	ignore_alpha = 0.5,
	blur = true,
})

-- Mini window rules
hl.window_rule({ match = { class = "kitty" }, opacity = "0.90 override 0.90" })
hl.window_rule({ match = { class = "brave-origin" }, opacity = "1.0 override 1.0" })
hl.window_rule({ match = { class = "spotify" }, opacity = "1.0 override 1.0" })

-- Pin all floating windows (stay visible across workspaces)
hl.window_rule({
	name = "pin-floating",
	match = { float = true },
	pin = true,
})

require("monitors")
