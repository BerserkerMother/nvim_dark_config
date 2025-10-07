require("telescope").setup(
  {
    defaults = {
      theme            = "ivy",
      layout_strategy  = "bottom_pane",
      sorting_strategy = "ascending",
      prompt_prefix    = "search: ",
      selection_caret  = "➜ ",
      winblend         = 10,
      border           = true,
      borderchars      = {
        prompt = { "─", " ", " ", " ", "─", "─", " ", " " },
        results = { " " },
        preview = { " " },
      },
    },
    extensions = {
      fzf = {
        fuzzy = true,
        override_generic_sorter = true,
        override_file_sorter = true,
        case_mode = "smart_case",
      }
    },
  }
)
require('telescope').load_extension('fzf')
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fc', function() builtin.find_files({ cwd = "~/.config/nvim" }) end,
  { desc = 'Telescope find on config dir' })
vim.keymap.set('n', '<leader>fw', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
