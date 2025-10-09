return {
  'nvim-mini/mini.nvim',
  version = '*',
  enabled = true,
  config = function()
    require("mini.surround").setup({
      mappings = {
        add = "<leader>sa",        -- add surrounding
        delete = "<leader>sd",     -- delete surrounding
        find = "<leader>sf",       -- find right
        find_left = "<leader>sF",  -- find left
        highlight = "<leader>sh",  -- highlight surrounding
        replace = "<leader>sr",    -- replace surrounding
        update_n_lines = "<leader>sn", -- update n_lines
      }
    })
  end
}
