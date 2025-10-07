return {
  'nvim-mini/mini.nvim',
  version = '*',
  enabled = true,
  config = function() require("mini.surround").setup() end
}
