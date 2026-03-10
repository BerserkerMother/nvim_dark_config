local on_attach_no_semantic_tokens = function(client, bufnr)
  -- This is the key line: setting the semanticTokensProvider to nil
  -- prevents the LSP server (rust-analyzer) from sending them.
  client.server_capabilities.semanticTokensProvider = nil

  -- You may want to add back any other on_attach logic you need here,
  -- such as custom keymaps. For example:
  -- vim.keymap.set('n', '<leader>K', vim.lsp.buf.hover, { buffer = bufnr })

  -- A notification to confirm it worked (optional)
  -- vim.notify("Disabled LSP semantic tokens for rust-analyzer", vim.log.levels.INFO, { title = "Rustacean.nvim" })
end

vim.g.rustaceanvim = {
  server = {
    on_attach = on_attach_no_semantic_tokens,
    settings = {
      ["rust-analyzer"] = {
        -- This helps with responsiveness
        lru = {
          capacity = 1024, -- Increase cache size if you have RAM to spare
        },
        -- Reduce how often it re-checks everything
        -- checkOnSave = false,
      },
    },
  }
}

