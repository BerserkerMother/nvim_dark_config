-- Set the suggestion items to a high-contrast Cloud White
vim.api.nvim_set_hl(0, 'BlinkCmpLabel', { fg = '#E0E0E0'})

-- Keep the matches Orange (Orange and Cream is a classic, readable combo)
vim.api.nvim_set_hl(0, 'BlinkCmpLabelMatch', { fg = '#FFA500'})

-- Ensure the 'Kind' (method, variable, etc.) is a slightly different 
-- shade so it doesn't clutter the main white text
vim.api.nvim_set_hl(0, 'BlinkCmpKind', { fg = '#AAAAAA' })

return {
  'saghen/blink.cmp',
  enabled = true,
  -- optional: provides snippets for the snippet source
  dependencies = { 'rafamadriz/friendly-snippets' },

  -- use a release tag to download pre-built binaries
  version = '1.*',
  -- AND/OR build from source, requires nightly: https://rust-lang.github.io/rustup/concepts/channels.html#working-with-nightly-rust
  -- build = 'cargo build --release',
  -- If you use nix, you can build from source using latest nightly rust with:
  -- build = 'nix run .#build-plugin',

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    -- All presets have the following mappings:
    -- C-space: Open menu or open docs if already open
    -- C-n/C-p or Up/Down: Select next/previous item
    -- C-e: Hide menu
    -- C-k: Toggle signature help (if signature.enabled = true)
    --
    -- See :h blink-cmp-config-keymap for defining your own keymap
    keymap = {
      preset = 'default',
      ["<CR>"] = { "accept", "fallback" },
      ["<S-Tab>"] = { "select_prev", "fallback" },
      ["<Tab>"] = { "select_next", "fallback" },
      ["<C-d>"] = { "scroll_documentation_down", "fallback" },
      ["<C-u>"] = { "scroll_documentation_up", "fallback" },
    },

    appearance = {
      nerd_font_variant = 'mono',
    },

    completion = {
      list = {
      -- Limit total items in the menu
      max_items = 20, 
      },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 300,
        window = {
          winhighlight = 'Normal:Normal,FloatBorder:FloatBorder,CursorLine:Visual,Search:None',
          border = "single"
        },
      },
      menu = {
        winhighlight = 'Normal:Normal,FloatBorder:FloatBorder,CursorLine:Visual,Search:None',
        border = "single",
        draw = {
          columns = {
            { "label", "label_description", gap = 1 }, { "kind" },
          },
          components = {
            -- kind_icon = {
            --   text = function(ctx)
            --     local kind_icon, _, _ = require('mini.icons').get('lsp', ctx.kind)
            --     return kind_icon
            --   end,
            --   -- (optional) use highlights from mini.icons
            --   highlight = function(ctx)
            --     local _, hl, _ = require('mini.icons').get('lsp', ctx.kind)
            --     return hl
            --   end,
            -- },
            -- kind = {
            --   -- (optional) use highlights from mini.icons
            --   highlight = function(ctx)
            --     local _, hl, _ = require('mini.icons').get('lsp', ctx.kind)
            --     return hl
            --   end,
            -- }
          }
        }
      },
      ghost_text = { enabled = false }
    },
    -- documentation = {
    --   menu = {
    --     border = "single"
    --   }
    -- },
    -- signature = { enabled = true },

    -- Default list of enabled providers defined so that you can extend it
    -- elsewhere in your config, without redefining it, due to `opts_extend`
    sources = {
      default = { 'lsp', 'path', --[[ 'snippets' ,]] 'buffer' },
      providers = {
        lsp = {
          -- This is the "magic" for heavy LSPs
          -- It filters items at the LSP level before they hit the Neovim UI
          max_items = 20,
          score_offset = 100,
        },
      }
    },

    -- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
    -- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
    -- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
    --
    -- See the fuzzy documentation for more information
    fuzzy = { implementation = "rust" }
  },
  opts_extend = { "sources.default" }
}
