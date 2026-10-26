MAIN_MOD = "SUPER"
TERMINAL = "foot"
FILE_EXPLORER = "nemo"
QS_CONFIG = "~/.config/quickshell"

MAIN_MONITOR = "eDP-1"
HOME_MAIN_MONITOR = "DP-1" -- DP-2

--- @type HL.ConfigOpt.Decoration
DECORATION = {
	rounding = 8,
	blur = {
		enabled = true,
		size = 8,
		passes = 2,
		xray = true,
	},
	shadow = {
		enabled = true,
		range = 20,
		render_power = 3,
		color = "rgba(1a1a1aee)",
	},
}

--- @type HL.ConfigOpt.General
GENERAL = {
	gaps_in = 4,
	gaps_out = 8,
	border_size = 2,
	resize_on_border = true,
	col = {
		active_border = "#61afef",
		inactive_border = "#282c34",
	},
}

--- @type HL.ConfigOpt.Gestures
GESTURES = {
	workspace_swipe_distance = 200,
}

--- @type HL.ConfigOpt.Cursor
CURSOR = {
	no_warps = true,
	no_hardware_cursors = true,
}

--- @type HL.ConfigOpt.Input
INPUT = {
	kb_layout = "us, th",
	kb_variant = "colemak_dh, ThaiMnc",
	kb_options = "grp:win_space_toggle",

	follow_mouse = 2,
	float_switch_override_focus = 0,

	touchpad = {
		natural_scroll = true,
	},

	sensitivity = 0,
}
