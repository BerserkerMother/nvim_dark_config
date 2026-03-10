return {
  'mrcjkb/rustaceanvim',
  enabled = true,
  config = function()
    require("fun.config.rustacean")
  end,
  version = '^8',
  lazy = false,
}
