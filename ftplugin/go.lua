-- Configuración para Go (estándar: tabs, no espacios)
vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.softtabstop = 4
vim.opt_local.expandtab = false  -- Go usa tabs
vim.opt_local.colorcolumn = "100"

-- Treesitter y folding
local ok = pcall(vim.treesitter.start)
if ok then
  vim.wo[0][0].foldmethod = "expr"
  vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
  vim.wo[0][0].foldlevel = 99
end
