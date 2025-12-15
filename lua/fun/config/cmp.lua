local cmp = require('cmp')

-- helper to truncate a string with ellipsis if too long
local function truncate(str, max_len)
  if not str then return "" end
  if #str > max_len then
    return vim.fn.strcharpart(str, 0, max_len - 1) .. "…"
  else
    return str
  end
end

cmp.setup({
  formatting = {
    -- fields = { "abbr", "kind", "menu" }, -- or whatever order you prefer
    format = function(entry, vim_item)
      local max_abbr = 40
      local max_menu = 20

      vim_item.abbr = truncate(vim_item.abbr, max_abbr)
      vim_item.menu = truncate(vim_item.menu, max_menu)

      return vim_item
    end,
  },
  window = {
    completion = {
      border = 'single',
      winhighlight = 'Normal:Normal,FloatBorder:FloatBorder,CursorLine:Visual,Search:None',
      zindex = 1001,
      scrolloff = 0,
      col_offset = 0,
      side_padding = 0,
      scrollbar = true,
    }
    ,
    documentation = {
      border = 'single',
      winhighlight = 'Normal:Normal,FloatBorder:FloatBorder,CursorLine:Visual,Search:None',
      zindex = 1001,
      scrolloff = 0,
      col_offset = 0,
      side_padding = 0,
      scrollbar = true,
    },
  },
  mapping = cmp.mapping.preset.insert({
    ['<Tab>'] = cmp.mapping.select_next_item(),
    ['<S-Tab>'] = cmp.mapping.select_prev_item(),
    ['<C-d>'] = cmp.mapping.scroll_docs(-4),
    ['<C-u>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
  }),
  -- Configure snippet expansion (example using luasnip)
  snippet = {
    expand = function(args)
      require("luasnip").lsp_expand(args.body)
    end,
  },

  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'vsnip' },   -- For vsnip users.
    { name = 'luasnip' }, -- For luasnip users.
    -- { name = 'ultisnips' }, -- For ultisnips users.
  }, {
    { name = 'buffer' },
  })
})
