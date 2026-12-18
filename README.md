# wezterm-config

Personal WezTerm configuration in Lua.

`wezterm.lua` loads the modules in `config/` (performance, appearance, keybindings, statusbar) and uses the `Noctalia` color scheme from `colors/`.

## Setup

Symlink or copy this directory into `~/.config/wezterm/`, then point WezTerm at `wezterm.lua`. If you keep it elsewhere, load it from your own config:

```lua
return require('/path/to/wezterm-config/wezterm.lua')
```