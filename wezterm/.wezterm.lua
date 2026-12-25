local wezterm = require 'wezterm'
local config = wezterm.config_builder()

config.default_domain = 'WSL:Ubuntu'
config.font = wezterm.font('HackGen Console NF')
config.font_size = 12.0
config.window_background_opacity = 0.95
config.use_fancy_tab_bar = false

return config