      
return {
  "brianhuster/live-preview.nvim",
  dependencies = {
      'nvim-telescope/telescope.nvim',
    },
  -- ft = "markdown", -- Only load this plugin for markdown files
  config = function()
    -- The setup is simple, we can use the defaults.
    require("live-preview").setup({})
  end,
}

    
