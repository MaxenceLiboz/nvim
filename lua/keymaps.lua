-- This file contains all of our custom keymappings

local map = vim.keymap.set

-- General Keymaps
map("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
map("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
map("n", "<leader>yy", "\"+yy", { desc = "Copy to clipboard" })
map("v", "<leader>yy", "\"+y", { desc = "Copy to clipboard" })
map("n", "<leader>p", "\"+p", { desc = "Past to clipboard" })


-- Window Navigation --
-- We are grouping these under <leader>w to make them discoverable by which-key
local window_maps = {
  h = { "<C-w>h", "Go to left window" },
  j = { "<C-w>j", "Go to down window" },
  k = { "<C-w>k", "Go to up window" },
  l = { "<C-w>l", "Go to right window" },
}

for key, cmd in pairs(window_maps) do
  map("n", "<leader>w" .. key, cmd[1], { desc = cmd[2] })
end

-- File Explorer (NvimTree)
map('n', '<leader>e', ':NvimTreeToggle<CR>', { desc = 'Toggle file explorer' })
map('n', '<leader>f', ':NvimTreeFindFile<CR>', { desc = 'Find current file in explorer' })

-- Telescope (Fuzzy Finder)
map('n', '<leader>ff', '<cmd>Telescope find_files<cr>', { desc = 'Find files' })
map('n', '<leader>fg', '<cmd>Telescope live_grep<cr>', { desc = 'Grep for text in project' })

-- Bufferline
map("n", "<leader>l", "<Cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })
map("n", "<leader>h", "<Cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
map("n", "<leader>c", "<Cmd>bdelete<CR>", { desc = "Close current buffer" })

-- Git Integrations
map("n", "<leader>gg", "<cmd>Neogit<CR>", { desc = "Open Neogit" })
map("n", "<leader>gB", "<cmd>G blame<CR>", { desc = "Git blame full file" })

-- Gitsigns - for line-level git actions
map("n", "<leader>gb", "<cmd>Gitsigns blame_line<CR>", { desc = "View git blame for line" })
map("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>", { desc = "Preview git hunk" })
map("n", "<leader>gd", "<cmd>Gitsigns diffthis<CR>", { desc = "Diff this commit" })
map("n", "<leader>gs", "<cmd>Gitsigns stage_hunk<CR>", { desc = "Stage git hunk" })
map("n", "<leader>gu", "<cmd>Gitsigns undo_stage_hunk<CR>", { desc = "Undo stage hunk" })
map("n", "<leader>gr", "<cmd>Gitsigns reset_hunk<CR>", { desc = "Reset git hunk" })

-- Markdown Live Preview
map("n", "<leader>ls", function()
  local file = vim.fn.expand("%") -- Get the current file name
  vim.cmd("LivePreview start " .. file)
end, { desc = "Start live preview for Markdown" })
map("n", "<leader>lp", "<cmd>LivePreview pick<CR>", { desc = "Start live preview for Markdown" })
map("n", "<leader>lc", "<cmd>LivePreview close<CR>", { desc = "Stop live preview" })
