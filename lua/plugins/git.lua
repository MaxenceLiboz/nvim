return {
  -- Plugin 1: gitsigns
  -- Adds git decorations to the sign column and provides hunk actions
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup({
        -- signs = { ... } -- You can customize the icons here if you want
        -- Other options are available, but the defaults are great.
      })
    end,
  },

  -- Plugin 2: Neogit
  -- A full Git client inside Neovim
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim", -- Required for diffing
      "nvim-telescope/telescope.nvim", -- Optional, for better commit log searching
    },
    config = true, -- Use default configuration
  },
}
