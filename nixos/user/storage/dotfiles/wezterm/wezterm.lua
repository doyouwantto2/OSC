local wezterm = require("wezterm")
local config = wezterm.config_builder()
local act = wezterm.action

-- =========================================================
-- Plugins
-- =========================================================

local bar = wezterm.plugin.require("https://github.com/adriankarlen/bar.wezterm")
bar.apply_to_config(config)

local workspace_picker = wezterm.plugin.require("https://github.com/isseii10/workspace-picker.wezterm")

workspace_picker.setup({
	zoxide_path = "zoxide",

	colors = {
		workspace_prefix = "#a6e3a1",
		zoxide_prefix = "#89b4fa",
		current_indicator = "#a6e3a1",
		text = "#cdd6f4",
		path = "#9399b2",
	},

	labels = {
		workspace = "[WS]",
		zoxide = "[DIR]",
		current = "<- current",
	},

	keybinds = {
		show_picker = { mods = "LEADER", key = "s" },
		create_workspace = { mods = "LEADER", key = "S" },
		rename_workspace = { mods = "LEADER", key = "r" },
	},
})

local workspace_manager = wezterm.plugin.require("https://github.com/ryanmsnyder/workspace-manager.wezterm")

workspace_manager.session_enabled = true
workspace_manager.session_restore_on_startup = true
workspace_manager.session_periodic_save_interval = 600
workspace_manager.session_max_scrollback_lines = 3500
workspace_manager.zoxide_path = "zoxide"

workspace_manager.colors = {
	prompt_accent = "#8bd5ca",
	muted = "#939ab7",
	workspace_name_current = "#8bd5ca",
	workspace_current_marker = "#8bd5ca",
	entry_name = "#8aadf4",
}

-- =========================================================
-- General appearance
-- =========================================================

config.color_scheme = "rebecca"
config.window_background_opacity = 0.9
config.warn_about_missing_glyphs = false
config.enable_wayland = true

config.use_fancy_tab_bar = true
config.hide_tab_bar_if_only_one_tab = false
config.tab_bar_at_bottom = false
config.enable_tab_bar = true

config.font_size = 10

-- =========================================================
-- Colors
-- =========================================================

local colors = {
	rosewater = "#f4dbd6",
	flamingo = "#f0c6c6",
	pink = "#f5bde6",
	mauve = "#c6a0f6",
	red = "#ed8796",
	maroon = "#ee99a0",
	peach = "#f5a97f",
	yellow = "#eed49f",
	green = "#a6da95",
	teal = "#8bd5ca",
	sky = "#91d7e3",
	sapphire = "#7dc4e4",
	blue = "#8aadf4",
	lavender = "#b7bdf8",
	text = "#cad3f5",
	subtext1 = "#b8c0e0",
	subtext0 = "#a5adcb",
	overlay2 = "#939ab7",
	overlay1 = "#8087a2",
	overlay0 = "#6e738d",
	surface2 = "#5b6078",
	surface1 = "#494d64",
	surface0 = "#363a4f",
	base = "#24273a",
	mantle = "#1e2030",
	crust = "#181926",
}

config.colors = {
	tab_bar = {
		background = colors.mantle,

		active_tab = {
			bg_color = colors.surface0,
			fg_color = colors.text,
			intensity = "Bold",
			underline = "None",
			italic = false,
			strikethrough = false,
		},

		inactive_tab = {
			bg_color = colors.base,
			fg_color = colors.subtext0,
		},

		inactive_tab_hover = {
			bg_color = colors.surface1,
			fg_color = colors.text,
			italic = true,
		},

		new_tab = {
			bg_color = colors.mantle,
			fg_color = colors.subtext1,
		},

		new_tab_hover = {
			bg_color = colors.surface1,
			fg_color = colors.text,
		},
	},

	split = "#FFFFFF",
}

config.window_frame = {
	active_titlebar_bg = colors.mantle,
	inactive_titlebar_bg = colors.base,
	font_size = 11,
}

-- =========================================================
-- Hyperlinks
-- =========================================================

config.hyperlink_rules = wezterm.default_hyperlink_rules()

table.insert(config.hyperlink_rules, {
	regex = [[\b[tt]\(\d+\)\b]],
	format = "https://example.com/tasks/?t=$1",
})

table.insert(config.hyperlink_rules, {
	regex = [["]?([\w\d]{1}[-\w\d]+)(/){1}([-\w\d\.]+)["]?]],
	format = "https://www.github.com/$1/$3",
})

-- =========================================================
-- Shell
-- =========================================================

config.default_prog = { "fish" }

-- =========================================================
-- Leader key
-- Alt+W, then release and press the next key
-- =========================================================

config.leader = {
	key = "w",
	mods = "ALT",
	timeout_milliseconds = 1000,
}

-- =========================================================
-- Workspace shortcuts
-- =========================================================

local workspaces = {
	{ key = "1", name = "main" },
	{ key = "2", name = "nixos" },
	{ key = "3", name = "research" },
	{ key = "4", name = "homelab" },
}

-- =========================================================
-- Pane and tab shortcuts
-- =========================================================

local resize_gap = 3

config.keys = {
	-- Split panes
	{
		mods = "LEADER",
		key = "a",
		action = act.SplitVertical({
			domain = "CurrentPaneDomain",
		}),
	},
	{
		mods = "LEADER",
		key = "d",
		action = act.SplitHorizontal({
			domain = "CurrentPaneDomain",
		}),
	},

	-- Swap panes
	{
		mods = "LEADER",
		key = "Space",
		action = act.PaneSelect({
			mode = "SwapWithActive",
		}),
	},

	-- New tab
	{
		mods = "LEADER",
		key = "t",
		action = act.SpawnTab("CurrentPaneDomain"),
	},

	-- Switch tabs
	{
		mods = "LEADER",
		key = "[",
		action = act.ActivateTabRelative(-1),
	},
	{
		mods = "LEADER",
		key = "]",
		action = act.ActivateTabRelative(1),
	},

	-- Navigate panes
	{
		mods = "LEADER",
		key = "h",
		action = act.ActivatePaneDirection("Left"),
	},
	{
		mods = "LEADER",
		key = "l",
		action = act.ActivatePaneDirection("Right"),
	},
	{
		mods = "LEADER",
		key = "k",
		action = act.ActivatePaneDirection("Up"),
	},
	{
		mods = "LEADER",
		key = "j",
		action = act.ActivatePaneDirection("Down"),
	},

	-- Resize panes
	{
		key = "LeftArrow",
		mods = "CTRL",
		action = act.AdjustPaneSize({
			"Left",
			resize_gap,
		}),
	},
	{
		key = "DownArrow",
		mods = "CTRL",
		action = act.AdjustPaneSize({
			"Down",
			resize_gap,
		}),
	},
	{
		key = "UpArrow",
		mods = "CTRL",
		action = act.AdjustPaneSize({
			"Up",
			resize_gap,
		}),
	},
	{
		key = "RightArrow",
		mods = "CTRL",
		action = act.AdjustPaneSize({
			"Right",
			resize_gap,
		}),
	},

	-- Workspace launcher
	{
		mods = "LEADER",
		key = "w",
		action = act.ShowLauncherArgs({
			title = "Workspaces",
			flags = "FUZZY|WORKSPACES",
		}),
	},

	-- Create workspace by name
	{
		mods = "LEADER",
		key = "n",
		action = act.PromptInputLine({
			description = "New workspace name",
			action = wezterm.action_callback(function(window, pane, line)
				if line and line:match("%S") then
					window:perform_action(
						act.SwitchToWorkspace({
							name = line,
						}),
						pane
					)
				end
			end),
		}),
	},
}

-- Quick switch to named workspaces
for _, workspace in ipairs(workspaces) do
	table.insert(config.keys, {
		mods = "LEADER",
		key = workspace.key,
		action = act.SwitchToWorkspace({
			name = workspace.name,
		}),
	})
end

-- Switch to previous/next workspace
table.insert(config.keys, {
	mods = "LEADER",
	key = ",",
	action = act.SwitchWorkspaceRelative(-1),
})

table.insert(config.keys, {
	mods = "LEADER",
	key = ".",
	action = act.SwitchWorkspaceRelative(1),
})

-- =========================================================
-- Session management
-- Uses the plugin's default shortcuts.
-- Do not add custom session EmitEvent bindings here.
-- =========================================================

workspace_manager.apply_to_config(config)

workspace_picker.apply_to_config(config)

return config
