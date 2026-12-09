return {
  'nvimtools/none-ls.nvim',
  dependencies  = {
    'nvim-lua/plenary.nvim',
    "nvimtools/none-ls-extras.nvim",
},
  config = function()
    local null_ls = require("null-ls")
    local flake8 = require("none-ls.diagnostics.flake8") -- none-ls-extras

    null_ls.setup({
      sources = flake8
    })
  end
}
