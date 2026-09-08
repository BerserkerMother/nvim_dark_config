require("telescope").setup(
  {
    defaults = {
      theme            = "ivy",
      layout_strategy  = "bottom_pane",
      sorting_strategy = "ascending",
      prompt_prefix    = "search: ",
      selection_caret  = "➜ ",
      winblend         = 10,
      border           = true,
      borderchars      = {
        prompt = { "─", " ", " ", " ", "─", "─", " ", " " },
        results = { " " },
        preview = { " " },
      },
    },
    extensions = {
      fzf = {
        fuzzy = true,
        override_generic_sorter = true,
        override_file_sorter = true,
        case_mode = "smart_case",
      }
    },
  }
)
require('telescope')--.load_extension('fzf')

-- ########################################################### DIR PICKER
-- telescope open dir picker with oil
local conf = require("telescope.config").values
local actions = require "telescope.actions"
local action_state = require "telescope.actions.state"

local function get_dirs(opts)
  opts = opts or {}
  local cwd = opts.cwd or vim.fn.getcwd()
  return vim.fn.systemlist('fd . --type d --color never ' .. cwd)
end


local function dir_picker(opts)
  opts = opts or {}
  require("telescope.pickers").new({}, {
    prompt_title = "Find Directory",
    finder = require("telescope.finders").new_table({
      results = get_dirs(opts),
    }),
    sorter = conf.file_sorter({}),
    attach_mappings = function(prompt_bufnr, map)
      actions.select_default:replace(function()
        actions.close(prompt_bufnr)
        local selection = action_state.get_selected_entry()
        -- print(vim.inspect(selection))
        require "oil".open(selection[1])
      end)
      return true
    end,
  }):find()
end

-- ########################################################### DIR PICKER

-- ########################################################### FUNCTION PICKER
-- like builtin.treesitter with symbols = {function, method}, but dedupes nodes
-- that some locals queries (e.g. Rust) capture as both function AND method
local function ts_function_picker()
  local bufnr = vim.api.nvim_get_current_buf()
  local ts = vim.treesitter
  local lang = ts.language.get_lang(vim.bo[bufnr].filetype)
  if not (lang and pcall(ts.language.add, lang)) then
    vim.notify("no treesitter parser for this buffer", vim.log.levels.WARN)
    return
  end
  local query = ts.query.get(lang, "locals")
  if not query then
    vim.notify("no locals query for " .. lang, vim.log.levels.WARN)
    return
  end

  local parser = assert(ts.get_parser(bufnr))
  parser:parse()
  local root = parser:trees()[1]:root()

  local results, seen = {}, {}
  for id, node in query:iter_captures(root, bufnr) do
    local kind = query.captures[id]
    if kind == "local.definition.function" or kind == "local.definition.method" then
      local row, col = node:range()
      local key = row .. ":" .. col
      if not seen[key] then
        seen[key] = true
        table.insert(results, {
          lnum = row + 1,
          col = col + 1,
          text = ts.get_node_text(node, bufnr),
        })
      end
    end
  end

  require("telescope.pickers").new({}, {
    prompt_title = "Functions",
    finder = require("telescope.finders").new_table({
      results = results,
      entry_maker = function(item)
        return {
          value = item,
          display = string.format("%4d  %s", item.lnum, item.text),
          ordinal = item.text,
          bufnr = bufnr,
          filename = vim.api.nvim_buf_get_name(bufnr),
          lnum = item.lnum,
          col = item.col,
        }
      end,
    }),
    previewer = conf.qflist_previewer({}),
    sorter = conf.generic_sorter({}),
  }):find()
end
-- ########################################################### FUNCTION PICKER

local builtin = require('telescope.builtin')
-- set picker keymaps
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
local pluging_path = vim.fn.stdpath("data") .. "/lazy"
vim.keymap.set('n', '<leader>fp', function() builtin.find_files({ cwd = pluging_path }) end,
  { desc = 'Telescope find on config dir' })
vim.keymap.set('n', '<leader>fc', function() builtin.find_files({ cwd = "~/.config/nvim" }) end,
  { desc = 'Telescope find on plugin dir' })
vim.keymap.set('n', '<leader>fw', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fd', function() dir_picker() end, { desc = 'Telescope dir picker' })
vim.keymap.set('n', '<leader>fs', ts_function_picker, { desc = 'Telescope treesitter functions' })
