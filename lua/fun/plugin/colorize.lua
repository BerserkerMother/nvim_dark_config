return {
  "norcalli/nvim-colorizer.lua",
  config = function()
    vim.o.termguicolors = true
    require('colorizer').setup({ 'css', 'scss', 'html', 'lua', 'javascript', 'typescript' }, {
      names = false,
    })
  end
}
