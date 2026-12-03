return {
  'nvim-telescope/telescope.nvim',
  dependencies = {
    {'nvim-lua/plenary.nvim'},
    { "nvim-telescope/telescope-live-grep-args.nvim" },
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
  },
  config = function()
    local telescope = require("telescope")
    local builtins = telescope.builtins
    local lga_actions = require("telescope-live-grep-args.actions")
    local actions = require("telescope.actions")
    local custom_functions = require('user/custom_functions')

    telescope.setup {
      defaults = {
        file_ignore_patterns = { "^.git/" },
        vimgrep_arguments = {
          "rg",
          "--color=never",
          "--no-heading",
          "--with-filename",
          "--line-number",
          "--column",
          "--smart-case",
          "--hidden",
          -- perf: skip huge/minified/binary content that stalls rg and the UI
          "--max-columns=300",
          "--max-columns-preview",
          "--max-filesize=1M",
          "--glob=!.git/",
          "--glob=!*.min.js",
          "--glob=!*.map",
        },
        mappings = {
          i = {
            ["<C-h>"] = "which_key",
            ['<C-n>'] = actions.cycle_history_next,
            ['<C-p>'] = actions.cycle_history_prev,
            ['<C-d>'] = actions.delete_buffer,
            ['<C-g>'] = custom_functions.downward_grep
          },
          n = {
            ['<C-g>'] = custom_functions.downward_grep,
          }
        },
        preview = {
          treesitter = false,
        }
      },
      pickers = {
        find_files = {
          hidden = true,
          -- find_command = { "rg", "--files", "--hidden", "--glob=!.git/", "--glob=!node_modules/" },
        }
      },
      extensions = {
        live_grep_args = {
          auto_quoting = true,
          mappings = {
            i = {
              ["<C-k>"] = lga_actions.quote_prompt(),
              ["<C-i>"] = lga_actions.quote_prompt({ postfix = " --iglob " }),
            },
            n = {
              ["<C-k>"] = lga_actions.quote_prompt(),
              ["<C-i>"] = lga_actions.quote_prompt({ postfix = " --iglob " }),
            }
          }
        }
      }
    }

    telescope.load_extension("live_grep_args")
    telescope.load_extension("fzf")
  end
}
