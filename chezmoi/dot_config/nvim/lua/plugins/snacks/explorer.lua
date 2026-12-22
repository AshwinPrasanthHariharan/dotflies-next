return {
  {
    "folke/snacks.nvim",

    keys = {
      {
        "<leader>e",
        function()
          Snacks.explorer()
        end,
        desc = "Explorer",
      },
    },

    opts = {
      explorer = {
        enabled = true,
        replace_netrw = true,
        trash = true,
      },

      picker = {
        sources = {
          explorer = {
            hidden = true,
            ignored = false,
            follow = true,
            focus = "list",
            layout = {
              preset = "sidebar",
              preview = "main",
            },
            win = {
              input = {
                keys = {
                  ["<leader>e"] = "close",
                },
              },
              list = {
                keys = {
                  ["<leader>e"] = "close",
                },
              },
            },
          },
        },
      },
    },
  },
}
