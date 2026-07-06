return {
  "mason-org/mason.nvim",
  dependencies = {
    "mason-org/mason-lspconfig.nvim",
    "neovim/nvim-lspconfig",
  },
  config = function()
    require("mason").setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        "elixirls",
        "gopls",
        "rust_analyzer",
        "pyright",
        "clangd",
        "ts_ls",
        "zls",
      },
      automatic_installation = true,
    })

    -- Keymaps cuando LSP se conecta
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        local opts = { buffer = args.buf }
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>ld", vim.diagnostic.open_float, opts)
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
      end,
    })

    -- Habilitar servidores con la nueva API nativa
    local servers = {
      "jdtls",
      "lua_ls",
      "elixirls",
      "gopls",
      "rust_analyzer",
      "pyright",
      "clangd",
      "ts_ls",
      "zls",
    }

    vim.lsp.config("elixirls", {
      filetypes = { "elixir", "heex" },
    })

    vim.lsp.config("gopls", {
      filetypes = { "go", "gomod" },
    })

    vim.lsp.enable(servers)
  end,
}
