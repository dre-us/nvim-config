vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true

-- netrw
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3

require("core.options")
require("core.keymaps")
require("core.lazy")
