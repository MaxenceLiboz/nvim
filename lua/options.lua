-- File to add options for nvim

opt = vim.opt
      
-- Set vim options here
opt.number = true             -- Show line numbers
opt.relativenumber = true     -- Show relative line numbers
opt.signcolumn = "yes"        -- Always show the sign column to prevent shifts

opt.showtabline = 2 	      -- Show tabs
opt.tabstop = 4               -- Number of spaces a tab counts for
opt.softtabstop = 4           -- Number of spaces to insert for a tab
opt.shiftwidth = 4            -- Number of spaces to use for auto-indent
opt.expandtab = true          -- Use spaces instead of tabs

opt.wrap = false              -- Do not wrap lines
opt.scrolloff = 8             -- Keep 8 lines of context around the cursor
opt.sidescrolloff = 3         -- minimal number of screen columns to keep to the left and right (horizontal) of the cursor if wrap is `false`
opt.wrap = true -- display a wrapped line
--opt.splitbelow = true -- open new split below
--opt.splitright = true -- open new split to the right

opt.hlsearch = true           -- Highlight all matches on search
opt.incsearch = true          -- Show search results as you type

opt.termguicolors = true      -- Enable true color support for cool themes
opt.updatetime = 50           -- Faster update time for plugins

opt.matchpairs = {"(:)", "{:}", "[:]", "<:>"}

-- Disable backup and swap files
opt.swapfile = false
opt.backup = false
opt.writebackup = false -- if a file is being edited by another program (or was written to file while editing with another program), it is not allowed to be edited
opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
opt.undofile = true


