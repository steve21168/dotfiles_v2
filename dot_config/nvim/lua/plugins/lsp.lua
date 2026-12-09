return {
  {
    'neovim/nvim-lspconfig',
    dependencies = { 'mason.nvim' },
    config = function()
      require("user.lsp")
    end
  },
  { 'williamboman/mason.nvim' },
}
