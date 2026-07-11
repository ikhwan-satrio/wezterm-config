local wezterm = require('wezterm')

return function(config)
  config.color_scheme = "Noctalia"

  config.font = wezterm.font('JetBrainsMono Nerd Font', { weight = 'Medium' })
  config.font_size = 12.0
  config.line_height = 1.1

  config.window_background_opacity = 0.95
  config.macos_window_background_blur = 20

  config.window_decorations = 'NONE'
  config.window_padding = {
    left = 8,
    right = 8,
    top = 8,
    bottom = 8,
  }

  config.enable_tab_bar = true
  config.hide_tab_bar_if_only_one_tab = true
  config.use_fancy_tab_bar = false
  config.tab_bar_at_bottom = false
  config.status_update_interval = 1000
end
