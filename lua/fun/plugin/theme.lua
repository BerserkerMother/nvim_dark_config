return {
  {
    "Shatur/neovim-ayu",
    priority = 1000,
    lazy = false,
    config = function()
      require('ayu').setup({
        overrides = {
          LineNr                   = { fg = "#A9A9A9" },
          Visual                   = { bg = "#212329" },   -- TODO: find better visual color
          -- DiagnosticError        = { fg = "#107178", bold = true },
          -- DiagnosticWarn             = { fg = "#FFCB6B", bold = true },
          -- DiagnosticInfo             = { fg = "#82AAFF", bold = true },
          -- DiagnosticHint             = { fg = "#C3E88D", bold = true },
          DiagnosticUnderlineError = { sp = "#F07178" },
          DiagnosticUnderlineWarn  = { sp = "#FFCB6B" },
          DiagnosticUnderlineInfo  = { sp = "#82AAFF" },
          DiagnosticUnderlineHint  = { sp = "#C3E88D" },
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
