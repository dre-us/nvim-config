return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    require('nvim-treesitter').install(
      {
        'go',
        'zig',
        'rust',
        'java',
        'elixir',
        'python',
        'heex',
        'eex',
        'html',
        'css',
        'json',
        'markdown',
        'bash',
        'lua',
      }
    )
  end,
}
