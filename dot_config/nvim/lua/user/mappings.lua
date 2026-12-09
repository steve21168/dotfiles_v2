local api = vim.api

local normal_mappings = {

  -- Single letter bindings
  { lhs = '<C-n>', rhs = ":Oil<CR>", desc = "Open parent directory" , opts = { silent = true }},
  { lhs = '<leader>t', rhs = ":Telescope find_files<CR>", desc = "Search files", opts = { silent = true } },
  { lhs = '<leader>b', rhs = ":Telescope buffers<CR>", desc = "Search Buffers", opts = { silent = true } },
  { lhs = '<leader>k', rhs = ":lua require('notify').dismiss { pending = true, silent = true }<CR>", desc = "Dismiss notifications", opts = { silent = true } },
  { lhs = '<leader>q', rhs = ':q<CR>', desc = "Quit", opts = { silent = true } },
  { lhs = '<leader>Q', rhs = ':q!<CR>', desc = "Quit!", opts = { silent = true } },
  { lhs = '<leader>w', rhs = ':w<CR>', desc = "Write", opts = { silent = true } },
  { lhs = '<leader>W', rhs = ':w!<CR>', desc = "Write!", opts = { silent = true } },
  { lhs = '<leader>x', rhs = ":bp <BAR> bd #<CR>", desc = "Buffer delete", opts = { silent = true }},
  { lhs = '<leader>X', rhs = ":bp <BAR> bd! #<CR>", desc = "Buffer delete!", opts = { silent = true }},
  { lhs = '<leader><left>', rhs = ":bp<CR>", desc = "Buffer last", opts = { silent = true }},
  { lhs = '<leader><right>', rhs = ":bnext<CR>", desc = "Buffer next", opts = { silent = true }},
  { lhs = '<leader>z', rhs = ":Lazy<CR>", desc = "Lazy", opts = { silent = true }},


  --  +Config
  { lhs = '<leader>cr', rhs = ":source ~/.config/nvim/init.lua <CR>", desc = "Reload config" },

  -- +Diagnostics
  { lhs = '<leader>dd', rhs = "<cmd>lua vim.diagnostic.open_float()<cr>", desc = "Diagnostics" },
  {
    lhs = '<leader>dc',
    rhs ="<cmd>lua vim.diagnostic.open_float({ format = function(diagnostic) return diagnostic['code'] end })<cr>",
    desc = "Diagnostic code"
  },
  { lhs = '<leader>dn', rhs = '<cmd>lua vim.diagnostic.goto_prev({ border = "rounded" })<CR>', desc = "Next" },
  { lhs = '<leader>dp', rhs = '<cmd>lua vim.diagnostic.goto_next({ border = "rounded" })<CR>', desc = "Previous" },

  {
    lhs = '<leader>f',
    rhs = ":lua require('telescope').extensions.live_grep_args.live_grep_args()<CR>",
    desc = "Grep",
    opts = { silent = true }
  },

  --+Edit
  { lhs = '<leader>ec', rhs = "guiw", desc = "Edit casing" },
  { lhs = '<leader>eC', rhs = "gUiw", desc = "Edit casing" },

  -- +Git
  { lhs = '<leader>gbl', rhs = ":Git blame<CR>", desc = "Blame", opts = { silent = true }},
  { lhs = '<leader>gc', rhs = ":Neogit commit<CR>", desc = "Neogit commit"},
  { lhs = '<leader>gg', rhs = ":Neogit<CR>", desc = "Neogit summary"},
  { lhs = '<leader>gp', rhs = ":Neogit pul<CR>", desc = "Neogit push"},
  { lhs = '<leader>gP', rhs = ":Neogit push<CR>", desc = "Neogit push"},
  { lhs = '<leader>gl', rhs = ":Gitsigns toggle_current_line_blame<CR>", desc = "Blame line"},
  { lhs = '<leader>gL', rhs = ":lua require 'gitsigns'.blame_line()<CR>", desc = "Blame line (popup)" },
  { lhs = '<leader>gbr', rhs = ":Neogit branch<CR>", desc = "Neogit branches"},

  -- +Cmdline Interace
  { lhs = '<leader>it', rhs = ":ToggleTerm direction=float<CR>", desc = "Toggleterm" },
  { lhs = '<leader>ig',  rhs = ":TermExec cmd=lazygit direction=float<CR>", desc = "Lazygit" },
  { lhs = '<leader>id',  rhs = ":TermExec cmd=lazydocker direction=float<CR>", desc = "Lazydocker" },

  -- +LSP
  { lhs = '<leader>li', rhs = ":checkhealth vim.lsp<CR>", desc = "LSP info" },
  { lhs = '<leader>lI', rhs = ":Mason<CR>", desc = "Mason installer info" },
  { lhs = '<leader>ld', rhs = ":lua vim.lsp.buf.definition()<CR>", desc = "Definition" },
  { lhs = '<leader>lr', rhs = ":lua vim.lsp.buf.references()<CR>", desc = "References" },
  { lhs = '<leader>lf', rhs = ":lua vim.lsp.buf.format()<CR>", desc = "Formatting" },
  { lhs = '<leader>lc', rhs = ":lua vim.lsp.buf.code_action()<CR>", desc = "Code actions" },
  { lhs = '<leader>lh', rhs = ":lua vim.lsp.buf.hover()<CR>", desc = "Hover" },
  { lhs = '<leader>lm', rhs = ":lua vim.lsp.buf.implementation()<CR>", desc = "Implementation"},
  { lhs = '<leader>ls', rhs = ":lua vim.lsp.buf.signature_help()<CR>", desc = "Signature help" },
  { lhs = '<leader>ln', rhs = ":lua vim.lsp.buf.rename()<CR>", desc = "Rename" },
  { lhs = '<leader>ll', rhs = ":lua vim.cmd.tabnew(vim.lsp.log.get_filename())<CR>", desc = "LspLog" },

  { lhs = '<leader>r', rhs = ":Telescope resume<CR>", desc = "Resume telescope search" },

  -- "+Search",
  { lhs = '<leader>sw', rhs = ':Telescope grep_string<CR>', desc = "Grep word under cursor" },
  { lhs = '<leader>sq', rhs = ':Telescope quickfix<CR>', desc = "Send quickfix to telescope" },
  { lhs = '<leader>ss', rhs = ':Telescope lsp_document_symbols<CR>', desc = "Search document symbols" },
  { lhs = '<leader>sm', rhs = ':Telescope lsp_document_symbols symbols=method<CR>', desc = "Search document methods" },
  { lhs = '<leader>sg', rhs = ":lua require('user/custom_functions').grep_quickfix_files()<CR>", desc = "Grep quickfix list" },

  -- +LuaDv
  {
    lhs = '<leader>ur',
    rhs = ":lua package.loaded[''] = nil <left><left><left><left><left><left><left><left><left>",
    desc = "Reload package",
  },
  { lhs = '<leader>ui', rhs = ":lua print(vim.inspect())<left><left>", desc = "Inspect" },

  -- +Dap
  { lhs = ',db', rhs = ":DapToggleBreakpoint<CR>", desc = "Toggle breakpoint"},
  { lhs = ',ds', rhs = ":DapContinue<CR>", desc = "Launch/Attach Dap"},
  { lhs = ',dr', rhs = ":lua require('dapui').toggle({ reset = true })<CR>", desc = "Toggle repl"},
  { lhs = ',dt', rhs = ":DapTerminate<CR>", desc = "Dap terminate"},
  { lhs = ',dl', rhs = ":DapShowLog<CR>", desc = "Dap terminate"},

  { lhs = ',pd', rhs = ":lua require('command-pat').OperateOnNSelection()<CR>", desc = "Run command on selection under cursor"},
  { lhs = ',pn', rhs = ":lua require('command-pat').OperateOnPattern()<CR>", desc = "Run command on pattern"},

  -- +AI
  { lhs = '<leader>ac', rhs = ":CodeCompanionChat<CR>", desc = "Open code companion chat"},
  { lhs = '<leader>aa', rhs = ":lua require('codecompanion').ui.open_chats()<CR>", desc = "List chats"},
  { lhs = '<leader>at', rhs = ":CodeCompanionChat Toggle<CR>", desc = "Toggle code companion chat"},
  { lhs = '<leader>ap', rhs = ":CodeCompanion <CR>", desc = "Open code companion prompt"},

  { lhs = '<F1>',  rhs = '<nop>', opts = {silent = true}},

  -- +SmartSplits
  { lhs = '<C-h>', rhs = ":lua require('smart-splits').move_cursor_left()<CR>", desc = "Move to left split", opts = { silent = true } },
  { lhs = '<C-j>', rhs = ":lua require('smart-splits').move_cursor_down()<CR>", desc = "Move to below split", opts = { silent = true } },
  { lhs = '<C-k>', rhs = ":lua require('smart-splits').move_cursor_up()<CR>", desc = "Move to above split", opts = { silent = true } },
  { lhs = '<C-l>', rhs = ":lua require('smart-splits').move_cursor_right()<CR>", desc = "Move to right split", opts = { silent = true } },
  { lhs = '<M-h>', rhs = ":lua require('smart-splits').resize_left()<CR>", desc = "Resize split left", opts = { silent = true } },
  { lhs = '<M-j>', rhs = ":lua require('smart-splits').resize_down()<CR>", desc = "Resize split down", opts = { silent = true } },
  { lhs = '<M-k>', rhs = ":lua require('smart-splits').resize_up()<CR>", desc = "Resize split up", opts = { silent = true } },
  { lhs = '<M-l>', rhs = ":lua require('smart-splits').resize_right()<CR>", desc = "Resize split right", opts = { silent = true } },
}

local visual_mappings = {
  { lhs = ',d', rhs = ":lua require('command-pat').OperateOnVSelection()<CR>", desc = "Run command on pattern"},
}

local mappings = { ['n'] = normal_mappings, ['v'] = visual_mappings }

for mode, mapping in pairs(mappings) do
  for _, map in ipairs(mapping) do
    local options = { desc = map['desc'] }
    local user_opts = map['opts']

    if user_opts then
      options = vim.tbl_extend('force', options, user_opts)
    end

    api.nvim_set_keymap(mode, map['lhs'], map['rhs'], options)
  end
end
