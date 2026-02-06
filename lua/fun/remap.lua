-- set leader
vim.g.mapleader = ' '

-- prev buffer remap
vim.keymap.set("n", "<C-p>", "<C-6>", {noremap = true, silent = true})

-- open oil
vim.keymap.set("n", "<C-n>", "<CMD>Oil<CR>")

-- save with ctrl-s
vim.keymap.set("n", "<C-s>", "<CMD>w<CR>")

-- remove search highlight
vim.keymap.set('n', '<esc>', ':nohlsearch<CR>', { noremap = true, silent = true })

-- execute current file
vim.api.nvim_create_autocmd("FileType", {
  pattern = "lua",
  callback = function()
    local opts = { buffer = true, silent = true, noremap = true }
    vim.keymap.set("n", "<leader>x", ":source %<CR>", opts)
  end,
})

-- TERMINAL ############################################################
-- open term
vim.keymap.set('n', '<leader>te', function()
  local height = math.floor(vim.o.lines * 0.25)
  vim.cmd.vnew()
  vim.env.CLEAR = true -- set CLEAN env var for termianl
  vim.cmd.term()
  vim.cmd.wincmd("J")
  vim.api.nvim_win_set_height(0, math.max(height, 5))
end, { desc = "opens a mini terminal at the bottom" })

-- get to insert mode right after terminal open
vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("open-term", { clear = true }),
  callback = function(arg)
    vim.keymap.set("t", "<C-w>k", [[<C-\><C-n><C-w>k]], { buffer = arg.buf })
    vim.keymap.set("t", "<C-w>j", [[<C-\><C-n><C-w>j]], { buffer = arg.buf })
    vim.o.number = false
    vim.o.relativenumber = false
    vim.cmd.startinsert()
  end
})

-- escape terminal mode
vim.keymap.set("t", "<esc><esc>", "<C-\\><C-N>")
-- ###################################################################

-- delete to void
vim.keymap.set("n", "<leader>dd", '"_dd')
vim.keymap.set("v", "<leader>d", '"_d')
-- yank to system register
vim.keymap.set("n", "<leader>yy", '"+yy')
vim.keymap.set("v", "<leader>y", '"+y')
-- paste from system register
vim.keymap.set("n", "<leader>p", '"+p')
--
-- hightlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end
})

-- Move selected line(s) down
vim.keymap.set('n', '<A-j>', ':m .+1<CR>==')
vim.keymap.set('n', '<A-k>', ':m .-2<CR>==')

-- Move visual-selected lines down/up
vim.keymap.set('v', '<A-j>', ":m '>+1<CR>gv=gv")
vim.keymap.set('v', '<A-k>', ":m '<-2<CR>gv=gv")
