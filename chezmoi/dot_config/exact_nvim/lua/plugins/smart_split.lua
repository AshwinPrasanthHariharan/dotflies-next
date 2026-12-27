return {
  "smart-splits-nvim/smart-splits.nvim",
  version = "^3.0.0",
  lazy = false,

  dependencies = {
    {
      "smart-splits-nvim/backend-tmux",
      main = "smart-splits-backend-tmux",
    },
  },

  config = function()
    require("smart-splits").setup({
      mux = {
        backend = "smart-splits-backend-tmux",
      },
      move = {
        at_edge = "split",
      },
    })

    local map = vim.keymap.set
    local splits = require("smart-splits")

    -- Navigate between Neovim splits and tmux panes
    map("n", "<C-h>", splits.move_cursor_left, { desc = "Move left" })
    map("n", "<C-j>", splits.move_cursor_down, { desc = "Move down" })
    map("n", "<C-k>", splits.move_cursor_up, { desc = "Move up" })
    map("n", "<C-l>", splits.move_cursor_right, { desc = "Move right" })

    -- Resize Neovim splits and tmux panes
    map("n", "<M-h>", splits.resize_left,  { desc = "Resize left" })
    map("n", "<M-j>", splits.resize_down,  { desc = "Resize down" })
    map("n", "<M-k>", splits.resize_up,    { desc = "Resize up" })
    map("n", "<M-l>", splits.resize_right, { desc = "Resize right" })
 end,
}
