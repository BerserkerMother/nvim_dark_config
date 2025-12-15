-- disable vim intro
vim.opt.shortmess:append("I")

-- set gui color
vim.o.termguicolors = true

-- line numbers
vim.o.number = true
vim.o.relativenumber = true

-- tab related
vim.o.expandtab = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2

-- signcolumn yes
vim.o.signcolumn = "yes"

-- undo tree
vim.opt.undofile = true
-- Set the directory where undo files will be stored
vim.opt.undodir = os.getenv("HOME") .. "/.local/state/undodir"

-- set diagnostic priority
vim.diagnostic.config({
  severity_sort = true,
})

