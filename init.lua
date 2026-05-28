vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true

-- netrw
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
--vim.g.netrw_browse_split = 4  -- Abrir archivos en ventana anterior
vim.g.netrw_altv = 1          -- Split vertical a la derecha
vim.g.netrw_alto = 0          -- Split horizontal abajo (no arriba)
vim.g.netrw_winsize = 25      -- Ancho del explorador (25%)
vim.g.netrw_preview = 1       -- Preview en split vertical

require("core.options")
require("core.keymaps")
require("core.lazy")
