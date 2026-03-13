-- Configuración específica para archivos Elixir
-- Este archivo se ejecuta automáticamente al abrir .ex o .exs

-- Opciones locales para Elixir (estándar: 2 espacios)
vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.softtabstop = 2
vim.opt_local.expandtab = true
vim.opt_local.colorcolumn = "98"

-- Intentar iniciar treesitter si el parser está disponible
local ok = pcall(vim.treesitter.start)
if ok then
  -- Folding con treesitter (solo si el parser está disponible)
  vim.wo[0][0].foldmethod = "expr"
  vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
  vim.wo[0][0].foldlevel = 99
else
  vim.notify("Parser de Elixir no instalado. Ejecuta :TSInstall elixir", vim.log.levels.WARN)
end
