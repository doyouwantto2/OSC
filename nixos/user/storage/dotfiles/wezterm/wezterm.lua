local wezterm = require("wezterm")
local config = wezterm.config_builder()
local act = wezterm.action

-- =========================================================
-- Plugins
-- =========================================================

local bar = wezterm.plugin.require("https://github.com/adriankarlen/bar.wezterm")
bar.apply_to_config(config)

-- Load the session plugin.
-- We define our own keybindings below instead of using
-- sessions.apply_to_config(), avoiding its default shortcuts.
local sessions = wezterm.plugin.require("https://github.com/abidibo/wezterm-sessions")

-- =========================================================
-- Appearance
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
	regex = [[["]?([\w\d]{1}[-\w\d]+)(/){1}([-\w\d\.]+)["]?]],
	format = "https://www.github.com/$1/$3",
})

-- =========================================================
-- Shell
-- =========================================================

config.default_prog = { "fish" }

-- =========================================================
-- Workspace shortcuts
-- =========================================================

local workspaces = {
	{ key = "1", name = "main" },
	{ key = "2", name = "nixos" },
	{ key = "3", name = "research" },
	{ key = "4", name = "homelab" },
}

local resize_gap = 3

config.leader = {
	key = "w",
	mods = "ALT",
	timeout_milliseconds = 1000,
}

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

	-- Navigate tabs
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

	-- Workspace picker
	{
		mods = "LEADER",
		key = "w",
		action = act.ShowLauncherArgs({
			title = "Workspaces",
			flags = "FUZZY|WORKSPACES",
		}),
	},

	-- Create a workspace by name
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

	-- Save current session
	{
		mods = "LEADER",
		key = "s",
		action = act({
			EmitEvent = "save_session",
		}),
	},

	-- Browse and load a saved session
	{
		mods = "LEADER",
		key = "L",
		action = act({
			EmitEvent = "load_session",
		}),
	},

	-- Restore saved state for the current workspace
	{
		mods = "LEADER",
		key = "r",
		action = act({
			EmitEvent = "restore_session",
		}),
	},

	-- Delete a saved session state
	{
		mods = "LEADER",
		key = "x",
		action = act({
			EmitEvent = "delete_session",
		}),
	},

	-- Edit a saved session state
	{
		mods = "LEADER",
		key = "e",
		action = act({
			EmitEvent = "edit_session",
		}),
	},

	-- Toggle automatic session saving
	{
		mods = "LEADER",
		key = "a",
		action = act({
			EmitEvent = "toggle_autosave",
		}),
	},

	-- Fork current session into a new workspace
	{
		mods = "LEADER",
		key = "f",
		action = act({
			EmitEvent = "fork_session",
		}),
	},
}

-- Quick switch to the four commonly used workspace names.
-- These shortcuts do not create all workspaces in advance.
for _, workspace in ipairs(workspaces) do
	table.insert(config.keys, {
		mods = "LEADER",
		key = workspace.key,
		action = act.SwitchToWorkspace({
			name = workspace.name,
		}),
	})
end

-- Switch to previous / next workspace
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
-- Session plugin configuration
-- =========================================================

-- The plugin's documented default options are:
-- auto_save_interval_s = 30
-- git_branch_warn = true
-- save_state_dir = "default-user-owned"
--
-- Since we use custom EmitEvent bindings, do not call
-- sessions.apply_to_config() here.

return config
