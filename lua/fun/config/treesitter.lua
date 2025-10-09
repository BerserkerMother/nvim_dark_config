require('nvim-treesitter.configs').setup({
  highlight = { enable = true },
  indent = { enable = true },
  ensure_installed = {
    "lua",
    "tmux",
    "c",
    "rust",
    "go",
    "sql",
    "json",
    "python",
    "markdown"
  }
})

-- do some manual labor
-- set tmux file
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
  pattern = { "tmux.conf", "*.tmux" },
  callback = function()
    vim.bo.filetype = "tmux"
  end
})
