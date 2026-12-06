require('config.options')

require('config.diagnostics')

require("config.keybindings")

require("config.lazy")

require("config.autocmds")

vim.o.background = "dark" -- "dark" or "light"
vim.cmd([[colorscheme gruvbox]])
