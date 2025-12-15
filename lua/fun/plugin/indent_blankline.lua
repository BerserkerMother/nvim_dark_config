return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  ---@module "ibl"
  ---@type ibl.config
  opts = {},
  enabled = true,
  lazy = false,

  config = function()
    local ibl = require("ibl")
    ibl.setup({ enabled = false })
    local config = require("ibl.config")
    vim.keymap.set("n", "<leader>ii", function()
      local enabled = not config.get_config(0).enabled
      ibl.setup({ enabled = enabled })
    end, { desc = "Toggle indent black line" })
  end
}
