vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local map = vim.keymap

-- Toggle relative number
map.set("n", "<leader>rn", ":set relativenumber!<CR>", {
  desc = "Toggle relative line numbers",
})

-- Dismiss notifications
map.set("n", "<leader>ud", "<cmd>NoiceDismiss<CR>", {
  desc = "Dismiss notifications",
})
--clipboard access
map.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
map.set({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })

map.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

map.set("n", "<leader>gc", "gcc", {
    remap = true,
    desc = "Comment current line",
})

-- Open current file at exact line/column in GUI Emacs
map.set("n", "<leader>ge", function()
  local file = vim.fn.expand("%:p")
  local line = vim.fn.line(".")
  local col = vim.fn.col(".")
  vim.fn.jobstart({ "emacs", string.format("+%d:%d", line, col), file }, { detach = true })
end, { desc = "Open file in GUI Emacs" })


vim.keymap.set("n", "<leader>mm", function()
  if vim.fn.exists(":MathConcealToggle") == 2 then
    vim.cmd("MathConcealToggle")
  end

  if type(_G.ToggleImages) == "function" then
    _G.ToggleImages()
  elseif vim.fn.exists(":ToggleImages") == 2 then
    vim.cmd("ToggleImages")
  end
end, { desc = "Toggle Math Conceal & Images", silent = true })
