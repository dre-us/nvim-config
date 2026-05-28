-- interfaz
vim.opt.number = true           -- Números de línea
vim.opt.relativenumber = true   -- Números relativos
vim.opt.cursorline = true       -- Resaltar línea actual
vim.opt.signcolumn = "yes"      -- Columna de signos siempre visible
vim.opt.colorcolumn = "80"      -- Línea vertical en columna 80
vim.opt.scrolloff = 8           -- Líneas de margen al hacer scroll
vim.opt.sidescrolloff = 8       -- Columnas de margen lateral
vim.opt.wrap = false            -- No envolver líneas largas
vim.opt.termguicolors = true    -- Colores de 24-bit
vim.opt.showmode = true         -- Mostrar modo actual
vim.opt.list = true             -- Mostrar caracteres invisibles
vim.opt.listchars = {
  trail = "·",      -- Espacios al final
  tab = "→ ",       -- Tabs
  nbsp = "␣",       -- Espacios no separables
  extends = "»",    -- Línea continúa a la derecha
  precedes = "«",   -- Línea continúa a la izquierda
}

-- indentacion
vim.opt.tabstop = 4             -- Ancho de tab
vim.opt.shiftwidth = 4          -- Ancho de indentación
vim.opt.softtabstop = 4         -- Espacios al presionar Tab
vim.opt.expandtab = true        -- Usar espacios en lugar de tabs
vim.opt.smartindent = true      -- Indentación inteligente
vim.opt.autoindent = true       -- Mantener indentación

-- busqueda
vim.opt.ignorecase = true       -- Ignorar mayúsculas al buscar
vim.opt.smartcase = true        -- Sensible si hay mayúsculas
vim.opt.hlsearch = true         -- Resaltar resultados
vim.opt.incsearch = true        -- Búsqueda incremental

-- portapapeles
vim.opt.clipboard = "unnamedplus"  -- Usar portapapeles del sistema

-- mouse
vim.opt.mouse = "a"             -- Habilitar mouse en todos los modos

-- splits
vim.opt.splitright = true       -- Splits verticales a la derecha
vim.opt.splitbelow = true       -- Splits horizontales abajo

-- Números absolutos en modo insertar, relativos en modo normal
vim.api.nvim_create_autocmd("InsertEnter", {
  pattern = "*",
  callback = function()
    vim.opt.relativenumber = false
  end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
  pattern = "*",
  callback = function()
    vim.opt.relativenumber = true
  end,
})