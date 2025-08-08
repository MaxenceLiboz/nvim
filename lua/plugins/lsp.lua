return {
  "neovim/nvim-lspconfig",
  dependencies = {
    -- Automatically install LSPs to stdpath for neovim
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    -- This function gets called for each language server that attaches to a buffer
    local on_attach = function(_, bufnr)
      local nmap = function(keys, func, desc)
        if desc then
          desc = "LSP: " .. desc
        end
        vim.keymap.set("n", keys, func, { buffer = bufnr, noremap = true, silent = true, desc = desc })
      end

      -- Keymaps for LSP actions
      nmap("gd", vim.lsp.buf.definition, "[G]o to [D]efinition")
      nmap("gD", vim.lsp.buf.declaration, "[G]o to [D]eclaration")
      nmap("gi", vim.lsp.buf.implementation, "[G]o to [I]mplementation")
      nmap("K", vim.lsp.buf.hover, "Hover Documentation")
      nmap("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")
      nmap("<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ction")
      nmap("gr", vim.lsp.buf.references, "[G]o to [R]eferences")
    end

    -- Setup mason so it can manage LSP servers
    require("mason").setup()

    -- This is where you list the servers you want to use
    local servers = {
      "jdtls", -- Java
      "intelephense", -- PHP
      "lua_ls", -- For our own config
      "html",
    }

    -- Make sure Mason install servers automatically
    require("mason-lspconfig").setup({
      ensure_installed = servers,
    })

    -- Get the lspconfig capabilities, but add completion capabilities from nvim-cmp
    local capabilities = require("cmp_nvim_lsp").default_capabilities()
    local lspconfig = require("lspconfig")

    -- Loop through the servers and set them up.
    -- mason-lspconfig will ensure they are installed and configured correctly.
    for _, server_name in ipairs(servers) do
      lspconfig[server_name].setup({
        on_attach = on_attach,
        capabilities = capabilities,
      })
    end
  end,
}
