local wezterm = require('wezterm')

return function()
  wezterm.on('format-tab-title', function(tab, tabs, panes, config, hover, max_width)
    local process = tab.active_pane.foreground_process_name
    process = process:match('([^/\\]+)$') or process
    process = process:gsub('^%.', '')
    process = process:gsub('%-unwrapped.*$', '')
    process = process:gsub('%-wrapped.*$', '')

    local icons = {
      nvim    = '',
      vim     = '',
      fish    = '󰈺',
      zsh     = '',
      bash    = '',
      sh      = '󰆍',
      git     = '󰊢',
      jj      = '󰊢',
      node    = '󰎙',
      tmux    = '',
      lazygit = '󰊢',
      python  = '',
      lua     = '',
      cargo   = '',
      docker  = '󰡨',
    }
    local icon = icons[process:lower()] or process

    local index = tab.tab_index + 1
    local text = string.format('[%d: %s ]', index, icon)

    if tab.is_active then
      return {
        { Attribute = { Intensity = 'Bold' } },
        { Foreground = { Color = '#89b4fa' } },
        { Background = { Color = '#1e1e2e' } },
        { Text = ' ' .. text .. ' ' },
        { Foreground = { Color = '#89b4fa' } },
        { Background = { Color = '#1e1e2e' } },
        { Text = '' },
      }
    else
      return {
        { Foreground = { Color = '#a6adc8' } },
        { Background = { Color = '#313244' } },
        { Text = ' ' .. text .. ' ' },
        { Foreground = { Color = '#313244' } },
        { Background = { Color = '#1e1e2e' } },
        { Text = '' },
      }
    end
  end)

  wezterm.on('update-status', function(window, pane)
    local cells = {}

    local mode = window:active_key_table()
    if mode == 'COPY' then
      table.insert(cells, { Foreground = { Color = '#1e1e2e' }, Background = { Color = '#a6e3a1' }, Text = ' COPY ' })
    elseif mode then
      table.insert(cells,
        { Foreground = { Color = '#1e1e2e' }, Background = { Color = '#f9e2af' }, Text = ' ' .. mode .. ' ' })
    else
      table.insert(cells, { Foreground = { Color = '#cdd6f4' }, Background = { Color = '#313244' }, Text = ' NORMAL ' })
    end

    local workspace = window:active_workspace()
    table.insert(cells,
      { Foreground = { Color = '#cdd6f4' }, Background = { Color = '#313244' }, Text = ' 󱂬 ' .. workspace .. ' ' })

    local date = wezterm.strftime(' %a %d %b  %H:%M ')
    table.insert(cells, { Foreground = { Color = '#cdd6f4' }, Background = { Color = '#45475a' }, Text = '' .. date })

    local hostname = wezterm.hostname()
    table.insert(cells,
      { Foreground = { Color = '#cdd6f4' }, Background = { Color = '#313244' }, Text = '' .. ' 󰒋 ' .. hostname .. ' ' })

    local elements = {}
    for _, cell in ipairs(cells) do
      table.insert(elements, { Background = cell.Background })
      table.insert(elements, { Foreground = cell.Foreground })
      table.insert(elements, { Text = cell.Text })
    end

    window:set_right_status(wezterm.format(elements))
  end)
end
