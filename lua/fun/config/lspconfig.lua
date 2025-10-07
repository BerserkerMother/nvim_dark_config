-- on lsp attach
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    local bufnr = args.buf

    if not client then
      return
    end

    local opts = { buffer = bufnr, noremap = true, silent = true }
    vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
    vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
    vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
    vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
    vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
    vim.keymap.set('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
    vim.keymap.set('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
    vim.keymap.set("n", "<leader>fm", function() vim.lsp.buf.format({}) end, opts)
    vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
    vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
    vim.keymap.set("n", "<leader>e", function() vim.diagnostic.open_float() end, opts)
  end
})

local opts = {}
local ok, mod = pcall(require, "cmp_nvim_lsp")
if ok then
  table["capabilities"] = mod.default_capabilities()
else
  print("failed to load cmp_nvim_lsp")
end

-- lua
vim.lsp.config('lua_ls', opts)
vim.lsp.enable('lua_ls')

-- rust
vim.lsp.config('rust_analyzer', opts)
vim.lsp.enable('rust_analyzer')

-- gopls
vim.lsp.config('gopls', opts)
vim.lsp.enable('gopls')

-- python
vim.lsp.config('pylsp', {
  capabilities = opts.capabilities or nil,
  settings = {
    pylsp = {
      plugins = {
        pycodestyle = {
          ignore = { 'W391' },
          maxLineLength = 100
        }
      }
    }
  }
})
vim.lsp.enable('pylsp')
