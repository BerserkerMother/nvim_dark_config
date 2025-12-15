return {
  dir = "~/ludicrous_lua/todo.nvim",
  config = function()
    local todo = require("todo")
    todo.setup()
    vim.keymap.set("n", "<leader>rm", "<CMD>RememberList<CR>", { desc = "opens todo list" })
  end
}
