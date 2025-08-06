-- Autocommands are events that trigger on certain actions.
-- We use them here to set options for specific file types.

-- Create an autocommand group to ensure our commands are not duplicated.
local ft_settings_group = vim.api.nvim_create_augroup("FileTypeSettings", { clear = true })

-- Set 2-space indentation for PHP files
vim.api.nvim_create_autocmd("FileType", {
  pattern = "php",
  group = ft_settings_group,
  callback = function()
    -- NOTE: We use vim.bo (buffer option) to set this only for the
    -- current buffer, not globally.
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
    vim.bo.shiftwidth = 2
  end,
})

-- Set 2-space indentation for lua files
vim.api.nvim_create_autocmd("FileType", {
  pattern = "lua",
  group = ft_settings_group,
  callback = function()
    -- NOTE: We use vim.bo (buffer option) to set this only for the
    -- current buffer, not globally.
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
    vim.bo.shiftwidth = 2
  end,
})

-- Create a group for our auto-save commands
local auto_save_group = vim.api.nvim_create_augroup("AutoSave", { clear = true })

-- Auto-save on leaving a buffer or losing focus of Neovim
vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
  group = auto_save_group,
  pattern = "*", -- Apply to all files
  command = "silent! wall", -- Silently write all buffers
  desc = "Auto-save on buffer leave or focus lost",
})
