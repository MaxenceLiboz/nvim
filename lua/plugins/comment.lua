-- Small plugin to be able to comment text with LSP
return {
  "echasnovski/mini.comment",
  event = "VeryLazy",
  config = function()
    -- This single line is all we need.
    -- It sets up the 'gc' operator for us.
    require("mini.comment").setup()
  end,
}
