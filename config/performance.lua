return function(config)
  config.default_prog = { 'fish', '-l' }

  config.front_end = 'WebGpu'
  config.max_fps = 120
  config.animation_fps = 60
  config.scrollback_lines = 10000
  config.enable_scroll_bar = false
  config.audible_bell = 'Disabled'
end
