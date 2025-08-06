return {
  "folke/which-key.nvim",
  event = "VeryLazy", -- Only load when we need it
  config = function()
    require("which-key").setup({})
  end,
}
