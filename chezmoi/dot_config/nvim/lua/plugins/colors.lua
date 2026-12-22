return {
  -- 1. The Core Theme
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = true,
      float = {
        transparent = true,
      },
      color_overrides = {
        mocha = {
          -- Makes NeoTree, Snacks, Lualine Normal, and UI accents mauve automatically
          blue = "#cba6f7",
          mauve = "#89b4fa", -- Original Blue (turns keywords/syntax accents -> Blue)
        },
      },
      integrations = {
        cmp = true,
        gitsigns = true,
        neotree = true,
        treesitter = true,
        notify = true,
        snacks = {
          enabled = true,
          indent_scope_color = "mauve",
        },
      },
      custom_highlights = function(colors)
        return {
          LineNr = { fg = colors.lavender },
          CursorLineNr = { fg = colors.yellow, bg = "NONE", style = { "bold" } },
          CursorLine = { bg = "NONE" },
          -- Only keep Lualine command mode since it uses peach by default
          lualine_a_command = { bg = colors.mauve, fg = colors.base, style = { "bold" } },
        }
      end,
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin-mocha")
    end,
  },

  -- 2. The Status Line
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons", "catppuccin/nvim" },
    opts = {
      options = {
        theme = "catppuccin-nvim",
        globalstatus = true,
        component_separators = { left = "│", right = "│" },
        section_separators = { left = "", right = "" },
      },
      sections = {
        lualine_x = {
          {
            function()
              local reg = vim.fn.reg_recording()
              return reg ~= "" and ("recording @" .. reg) or ""
            end,
          },
        },
        lualine_y = { "fileformat", "filetype" },
      },
    },
  },
}
