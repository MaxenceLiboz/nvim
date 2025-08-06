return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons", -- We already have this, but it's good to specify
  config = function()
    require("bufferline").setup({
      options = {
        -- Use the devicons plugin to show file icons
        diagnostics = "nvim_lsp",
        show_buffer_close_icons = true,
        show_close_icon = "always",
        separator_style = "thin",
        -- Add a bit of space on the left and right edges
        offsets = {
          {
            filetype = "NvimTree",
            text = "File Explorer",
            text_align = "center",
            separator = true,
          },
        },
      },
    })
  end,
}
