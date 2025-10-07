return {
  {
    "Shatur/neovim-ayu",
    priority = 1000,
    lazy = false,
    config = function()
      require('ayu').setup({
        overrides = {
          LineNr = { fg = "#A9A9A9" },
        },
      })
    end
  },
  {
    "olimorris/onedarkpro.nvim",
    priority = 1000,
    lazy = false,
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000
  },
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  }
}
