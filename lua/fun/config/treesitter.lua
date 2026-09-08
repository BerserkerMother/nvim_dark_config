local ts = require("nvim-treesitter")
local parsers = {
  "lua", "c", "rust", "go", "sql", "json", "python", "markdown", "typst"
}
ts.install(parsers)

local group = vim.api.nvim_create_augroup("TreesitterSetup", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  callback = function(args)
    local ok = pcall(vim.treesitter.start, args.buf)
    if ok then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  group = group,
  pattern = { "*tmux.conf", "*.tmux" },
  callback = function()
    vim.bo.filetype = "tmux"
  end,
})

local parsers = pcall(require, "nvim-treesitter.parsers")
if parsers then
  local ok, mod = pcall(require, "nvim-treesitter.parsers")
  if ok and not mod.ft_to_lang then
    mod.ft_to_lang = function(ft)
      return vim.treesitter.language.get_lang(ft) or ft
    end
  end
end
