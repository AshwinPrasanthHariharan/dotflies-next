
return {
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
