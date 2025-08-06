return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000, -- Make sure this theme is loaded first
  config = function()
    -- load the colorscheme here
    vim.cmd.colorscheme "catppuccin"
  end,
}
