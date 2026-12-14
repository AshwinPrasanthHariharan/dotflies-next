vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local map = vim.keymap
-- Explorer shortcut
map.set("n", "<leader>cd", vim.cmd.Ex)

-- Toggle relative number
map.set("n", "<leader>rn", ":set relativenumber!<CR>", {
  desc = "Toggle relative line numbers",
})

-- Neo-tree toggle
map.set(
  "n",
  "<leader>e",
  "<cmd>Neotree filesystem reveal toggle left<CR>"
)

-- Dismiss notifications
map.set("n", "<leader>ud", "<cmd>NoiceDismiss<CR>", {
  desc = "Dismiss notifications",
})
--clipboard access
map.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
map.set({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

vim.keymap.set("n", "<leader>gc", "gcc", {
    remap = true,
    desc = "Comment current line",
})
