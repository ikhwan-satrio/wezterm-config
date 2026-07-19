local wezterm = require('wezterm')
local act = wezterm.action

return function(config)
  config.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 1000 }

  config.disable_default_key_bindings = false

  config.keys = {
    -- Split pane
    { key = '\\',  mods = 'LEADER',       action = act.SplitHorizontal({ domain = 'CurrentPaneDomain' }) },
    { key = '-',   mods = 'LEADER',       action = act.SplitVertical({ domain = 'CurrentPaneDomain' }) },

    -- Navigasi antar pane (vim motion)
    { key = 'h',   mods = 'LEADER',       action = act.ActivatePaneDirection('Left') },
    { key = 'j',   mods = 'LEADER',       action = act.ActivatePaneDirection('Down') },
    { key = 'k',   mods = 'LEADER',       action = act.ActivatePaneDirection('Up') },
    { key = 'l',   mods = 'LEADER',       action = act.ActivatePaneDirection('Right') },

    -- Resize pane
    { key = 'H',   mods = 'LEADER|SHIFT', action = act.AdjustPaneSize({ 'Left', 5 }) },
    { key = 'J',   mods = 'LEADER|SHIFT', action = act.AdjustPaneSize({ 'Down', 5 }) },
    { key = 'K',   mods = 'LEADER|SHIFT', action = act.AdjustPaneSize({ 'Up', 5 }) },
    { key = 'L',   mods = 'LEADER|SHIFT', action = act.AdjustPaneSize({ 'Right', 5 }) },

    -- Tab
    { key = 'c',   mods = 'LEADER',       action = act.SpawnTab('CurrentPaneDomain') },
    { key = 'x',   mods = 'LEADER',       action = act.CloseCurrentPane({ confirm = true }) },
    { key = 'n',   mods = 'LEADER',       action = act.ActivateTabRelative(1) },
    { key = 'p',   mods = 'LEADER',       action = act.ActivateTabRelative(-1) },

    -- Zoom pane
    { key = 'z',   mods = 'LEADER',       action = act.TogglePaneZoomState },

    -- Copy mode (vi-style)
    { key = '[',   mods = 'LEADER',       action = act.ActivateCopyMode },

    -- Reload config
    { key = 'r',   mods = 'LEADER',       action = act.ReloadConfiguration },

    -- Ganti tab pakai Ctrl+Shift+Left/Right
    { key = 'LeftArrow',  mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(-1) },
    { key = 'RightArrow', mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(1) },

    -- Command palette & launcher
    { key = 'p',   mods = 'CTRL|SHIFT',   action = act.ActivateCommandPalette },
    { key = 'l',   mods = 'CTRL|SHIFT',   action = act.ShowLauncher },
    { key = 'F12', mods = 'NONE',         action = act.ShowDebugOverlay },
  }

  -- Loncat cepat ke tab 1-9 pakai LEADER + angka
  for i = 1, 9 do
    table.insert(config.keys, {
      key = tostring(i),
      mods = 'LEADER',
      action = act.ActivateTab(i - 1),
    })
  end

  config.mouse_bindings = {
    {
      event = { Up = { streak = 1, button = 'Left' } },
      mods = 'CTRL',
      action = act.OpenLinkAtMouseCursor,
    },
  }
end
