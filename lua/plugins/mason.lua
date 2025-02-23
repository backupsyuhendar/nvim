
-- Mason setup
require("mason").setup({
  ui = {
    border = "rounded",
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "✗"
    },
  },
})

-- Mason LSP integration
require("mason-lspconfig").setup({
  ensure_installed = { 
	  "pyright", 
	  "lua_ls" 
  },
  automatic_installation = true,
})
