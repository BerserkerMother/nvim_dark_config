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
    vim.keymap.set("n", "K", function() vim.lsp.buf.hover({ border = 'single', }) end, opts)
    vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
    vim.keymap.set("n", "<leader>e", function() vim.diagnostic.open_float() end, opts)
  end
})

-- toggle inlay types
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.server_capabilities.inlayHintProvider then
      vim.keymap.set("n", "<leader>it", function()
        local enabled = not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
        vim.lsp.inlay_hint.enable(enabled, { bufnr = 0 })
      end, { desc = "toggle inlay types if available" })
    else
      print("client doesn't support overlay")
    end
  end,
})

local capabilities = vim.lsp.protocol.make_client_capabilities()
local ok, mod = pcall(require, "blink.cmp")
if ok then
  capabilities = mod.get_lsp_capabilities()
else
  print("failed to load cmp_nvim_lsp")
end

-- lua
vim.lsp.config('lua_ls', {
  capabilities = capabilities,
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",
      },
      workspace = {
        checkThirdParty = false,
      },
      hint = {
        enable = true,
        arrayIndex = "Auto",
        await = true,
        paramName = "All",
        paramType = true,
        setType = true,
      },
      diagnostics = {
        globals = { "vim" },
      },
    },
  }
})
vim.lsp.enable('lua_ls')

-- rust
-- switched to rustaceanvim
vim.lsp.config('rust_analyzer', {
  capabilities = capabilities,
  settings = {
    ["rust-analyzer"] = {
      -- checkOnSave = { enable = false },
      --
      -- cachePriming = { enable = false },

      -- Reduce the number of syntax trees kept in memory (default ~128)
      lru = { capacity = 48 }, -- tune: 32..128 (smaller = less RAM, slower responses)

      -- Turn off proc-macro expansion (saves CPU/RAM but may hide macro-resolved info)
      -- procMacro = { enable = false },

      -- Ignore large dirs (relative to workspace root)
      -- files = { excludeDirs = { "target", "node_modules", ".direnv", ".git" } },

      -- Optional: put rust-analyzer build artifacts somewhere else to avoid lock contention
      -- cargo = { targetDir = "./target/rust-analyzer-target" },

      -- Optionally explicitly list the Cargo.toml(s) you actually want analyzed
      -- linkedProjects = { "./crate-a/Cargo.toml" } -- useful in monorepos
    }
  }
})
vim.lsp.enable('rust_analyzer')

-- gopls
vim.lsp.config('gopls', {
  settings = {
    gopls = {
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      }
    }
  },
  capabilities = capabilities
})
vim.lsp.enable('gopls')

-- python
vim.lsp.config('pylsp', {
  capabilities = capabilities,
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

vim.lsp.config('sqls', {
  capabilities = capabilities
})

vim.lsp.enable("sqls")

vim.lsp.config("jsonls", {
  settings = {
    json = {
      validate = { enable = true },
      format = { enable = true },
    }
  },
  capabilities = capabilities
})

vim.lsp.enable("jsonls")

-- vim.lsp.config("clangd", {})
-- vim.lsp.enable("clangd")
