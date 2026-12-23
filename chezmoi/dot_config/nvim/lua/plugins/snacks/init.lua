return {
  {
    "folke/snacks.nvim",

    priority = 1000,
    lazy = false,

    opts = {
      dashboard = {
        enabled = true,
      },
    },
  },

  {
    import = "plugins.snacks.dashboard",
  },

  {
    import = "plugins.snacks.terminal",
  },

  {
    import = "plugins.snacks.picker",
  },

  {
    import = "plugins.snacks.explorer",
  },

  {
    import = "plugins.snacks.scroll",
  },

  {
    import = "plugins.snacks.indent",
  },
  { 
    import = "plugins.snacks.image"
  }
}
