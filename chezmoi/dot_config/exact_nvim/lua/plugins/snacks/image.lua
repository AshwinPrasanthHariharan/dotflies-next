return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,

  opts = {
    image = {
      enabled = true,
      doc = {
        enabled = false, -- no auto-hover; use <leader>ip on demand
        inline = false,
        float = true,
        conceal = function()
            return false
        end,
        max_width = 40,
        max_height = 30,
      },
      math = {
        enabled = false,
      },
    },
    styles = {
      snacks_image = {
        relative = "editor",
        col = -1,
      },
    },
  },

  keys = {
    {
      "<leader>ip",
      function()
        Snacks.image.hover()
      end,
      mode = "n",
      desc = "Preview image under cursor",
    },
  },
}
