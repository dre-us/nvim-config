local keymap = vim.keymap.set

-- Moverse entre ventanas más fácil
keymap("n", "<C-h>", "<C-w>h", { desc = "Ir a ventana izquierda" })
keymap("n", "<C-j>", "<C-w>j", { desc = "Ir a ventana abajo" })
keymap("n", "<C-k>", "<C-w>k", { desc = "Ir a ventana arriba" })
keymap("n", "<C-l>", "<C-w>l", { desc = "Ir a ventana derecha" })

-- Redimensionar ventanas (Ctrl + flechas)
keymap("n", "<C-Up>", ":resize +2<CR>", { desc = "Aumentar altura" })
keymap("n", "<C-Down>", ":resize -2<CR>", { desc = "Reducir altura" })
keymap("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Reducir ancho" })
keymap("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Aumentar ancho" })

-- Manejo de buffers
keymap("n", "<leader>bd", ":bdelete<CR>", { desc = "Cerrar buffer" })
keymap("n", "<S-l>", ":bnext<CR>", { desc = "Buffer siguiente" })
keymap("n", "<S-h>", ":bprevious<CR>", { desc = "Buffer anterior" })

-- Mover líneas arriba/abajo
keymap("v", "J", ":m '>+1<CR>gv=gv", { desc = "Mover selección abajo" })
keymap("v", "K", ":m '<-2<CR>gv=gv", { desc = "Mover selección arriba" })

-- Mantener selección al indentar
keymap("v", "H", "<gv", { desc = "Indentar izquierda" })
keymap("v", "L", ">gv", { desc = "Indentar derecha" })

-- Limpiar resaltado de búsqueda
keymap("n", "<leader>nh", ":nohl<CR>", { desc = "Quitar resaltado" })

-- Guardar archivo rápido
keymap("n", "<leader>w", ":w<CR>", { desc = "Guardar archivo" })

-- Salir rápido
keymap("n", "<leader>q", ":q<CR>", { desc = "Cerrar ventana" })

-- Seleccionar todo
keymap("n", "<C-a>", "gg<S-v>G", { desc = "Seleccionar todo" })

-- Copiar al portapapeles del sistema
keymap({ "n", "v" }, "<leader>y", '"+y', { desc = "Copiar al sistema" })
keymap("n", "<leader>Y", '"+Y', { desc = "Copiar línea al sistema" })

-- Abrir terminal
keymap("n", "<leader>tt", ":terminal<CR>", { desc = "Abrir terminal" })
keymap("t", "<Esc>", "<C-\\><C-n>", { desc = "Salir de modo terminal" })

-- Folding
keymap("n", "<leader>a", "za", { desc = "Toggle fold" })

-- Explorador de archivos (toggle)
keymap("n", "<leader>e", ":Lexplore<CR>", { desc = "Toggle netrw" })

-- Sobrescribir keymaps de netrw para navegación entre ventanas
vim.api.nvim_create_autocmd("FileType", {
  pattern = "netrw",
  callback = function()
    local opts = { buffer = true, remap = true }
    vim.keymap.set("n", "<C-h>", "<C-w>h", opts)
    vim.keymap.set("n", "<C-j>", "<C-w>j", opts)
    vim.keymap.set("n", "<C-k>", "<C-w>k", opts)
    vim.keymap.set("n", "<C-l>", "<C-w>l", opts)
    -- Navegación estilo nvim-tree
    vim.keymap.set("n", "l", "<CR>", opts)  -- Abrir/expandir
  end,
})