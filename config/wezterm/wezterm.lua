local wezterm = require 'wezterm'
local config = wezterm.config_builder()

config.default_prog = { '/bin/zsh', '-l', '-c', 'tmux new-session -A -s dev' }

config.font = wezterm.font('Monaspace Neon')
config.font_size = 13.0

config.enable_tab_bar = false
config.window_decorations = 'RESIZE'
config.term = 'xterm-256color'

return config
