return{
    {
    "HiPhish/rainbow-delimiters.nvim",
    },
    {
        "rachartier/tiny-inline-diagnostic.nvim",
        event = "LspAttach", priority = 1000,
        config = function()
            require("tiny-inline-diagnostic").setup({
                preset = "modern",
            })
        end,
    },
  {
    "folke/lazydev.nvim",
    ft = "lua",

    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  {
  "linux-cultist/venv-selector.nvim",
  ft = "python", -- Load when opening Python files
  keys = { { ",v", "<cmd>VenvSelect<cr>" } }, -- Open picker on keymap
  opts = {
    options = {
      picker = "snacks",
    },
    search = {}   -- custom search definitions
  },
},
{
  "https://codeberg.org/grafcube/suedit.nvim",
  dependencies = "akinsho/toggleterm.nvim",
  opts = { cmd = "doas" }
  -- eg: { cmd = "run0" }
},
}
