
local exclude_dirs = {
  ".git",
  ".pixi",
  ".venv",
  "venv",
  "__pycache__",
  ".pytest_cache",
  ".ruff_cache",
  ".mypy_cache",
  "node_modules",
}

return {
  "folke/snacks.nvim",

  keys = {
    { "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
    { "<leader>fg", function() Snacks.picker.grep() end, desc = "Live Grep" },
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<leader>fh", function() Snacks.picker.help() end, desc = "Help Tags" },
  },

  opts = {
    picker = {
      enabled = true,
      sources = {
        files = {
          hidden = true,
          ignored = false,
          follow = false,
          exclude = exclude_dirs,
        },
        grep = {
          hidden = true,
          ignored = false,
          exclude = exclude_dirs,
        },
      },
    },
  },
}
