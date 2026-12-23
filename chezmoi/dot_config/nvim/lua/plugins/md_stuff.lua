
return {
-- {
--   "pxwg/math-conceal.nvim",
--   event = "VeryLazy",
--   main = "math-conceal",
--   version = "*",
--   build = function(plugin)
--     require("math-conceal.install").install({ root = plugin.dir, wait = true })
--   end,
--   opts = {
--     conceal = {},
--     ft = { "plaintex", "tex", "context", "bibtex", "markdown", "typst" },
--     opt = {
--       conceallevel = 2,
--       concealcursor = "n",
--     },
--     image = {
--       enabled = true,
--     },
--   },
-- },
  -- Markdown table formatter
  {
    "timantipov/md-table-tidy.nvim",
    ft = { "markdown" },

    opts = {
      padding = 1,
      keymap = {
        table_tidy = "<leader>tc",
        table_tidy_all = "<leader>ta",
      },
    },
  },
}
