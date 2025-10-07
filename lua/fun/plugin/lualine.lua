return {
  'nvim-lualine/lualine.nvim',
  config = function()
    require('fun.config.lualine')
  end,
  dependencies = { 'nvim-tree/nvim-web-devicons' }
}
