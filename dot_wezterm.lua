local config = {}
local wezterm = require 'wezterm'
local action = wezterm.action
local smart_splits = wezterm.plugin.require('/Users/stevengoodstein/.local/share/nvim/lazy/smart-splits.nvim')
local tabline = wezterm.plugin.require('file:///Users/stevengoodstein/.local/share/wezterm-plugins/tabline.wez')

config.color_scheme = 'Catppuccin Frappe'
config.font = wezterm.font('RobotoMono Nerd Font')
config.hide_tab_bar_if_only_one_tab = true
config.window_decorations = "RESIZE"

config.keys  = {
  { key = 'F1', action = wezterm.action.DisableDefaultAssignment },
  { key = 'l', modifier = 'CTRL', action = wezterm.action.DisableDefaultAssignment },
  {
    key = "f",
    mods = "CMD",
    action = action.Search { CaseInSensitiveString = "" }
  },
  {
    key = '|',
    mods = 'SHIFT|CTRL',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
  },
  {
    key = '_',
    mods = 'SHIFT|CTRL',
    action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
  },
}

smart_splits.apply_to_config(config)

tabline.setup({
  options = {
    theme = config.color_scheme,
  },
})
tabline.apply_to_config(config)

return config
