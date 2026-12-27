local close_key = {
  ["<leader>e"] = "close",
}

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
    {
      "<leader>e",
      function()
        Snacks.explorer()
      end,
      desc = "Toggle Explorer",
    },
  },

  opts = {
    explorer = {
      enabled = true,
    },
    picker = {
      sources = {
        explorer = {
          hidden = true,
          ignored = false,
          exclude = exclude_dirs,
          win = {
            input = { keys = close_key },
            list = { keys = close_key },
          },
        },
      },
    },
  },
}
