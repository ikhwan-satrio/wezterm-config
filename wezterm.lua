local wezterm = require('wezterm')
local config = wezterm.config_builder()

-- Load modules
require('config.performance')(config)
require('config.appearance')(config)
require('config.keybindings')(config)
require('config.statusbar')()

config.color_scheme = "Noctalia"
return config
