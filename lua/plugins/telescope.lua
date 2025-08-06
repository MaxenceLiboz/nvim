return {
  'nvim-telescope/telescope.nvim',
  branch = '0.1.x',
  dependencies = { 'nvim-lua/plenary.nvim' },
  config = function()
      local telescope = require("telescope")
      local actions = require("telescope.actions")

      telescope.setup({
          defaults = {
              path_display = { "truncate" },
              mappings = {
                  i = {
                      ["<C-k>"] = actions.move_selection_previous,
                      ["<C-j>"] = actions.move_selection_next,
                  },
              },
          },
      })

      -- Keymaps
      vim.keymap.set('n', '<leader>ff', '<cmd>Telescope find_files<cr>', { desc = 'Find files' })
      vim.keymap.set('n', '<leader>fg', '<cmd>Telescope live_grep<cr>', { desc = 'Grep for text in project' })
  end
}
