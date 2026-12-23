return {
  {
    "brianhuster/live-preview.nvim",
    keys = {
      {
        "<leader>mp",
        "<cmd>LivePreview start<cr>",
        ft = "markdown",
        desc = "Markdown Preview",
      },
    },
    config = function()
      require("livepreview.config").set({
        -- Option A: Firefox / LibreWolf / Zen (opens an isolated window)
        browser = "librewolf --new-window",
        -- browser = "zen-browser --new-window",

        -- Option B: Chromium / Brave / Chrome (standalone window)
        -- browser = "chromium --new-window",
        -- browser = "brave --new-window",
      })
    end,
  },
}
