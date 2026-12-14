return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    image = {
      enabled = true,
      -- Max dimensions when opening an image file directly in a buffer
      max_width = 40,
      max_height = 30,
      doc = {
        enabled = true, -- Automatically render images in Markdown/HTML/etc.
        inline = false, -- Render inline inside the buffer (set false for floating preview only)
        -- Max dimensions (in terminal columns/rows) for inline & hover previews in Markdown/docs
        max_width = 60,
        max_height = 30,
        float = true, -- Show floating preview if inline is disabled or image is large
      },
    },
  },
  keys = {
    -- Hover/preview image under cursor on demand
    { "<leader>si", function() Snacks.image.hover() end, desc = "Preview image under cursor" },
  },
}
