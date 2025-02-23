-- LSP Config with Mason
local lspconfig = require("lspconfig")
local mason_lspconfig = require("mason-lspconfig")

-- LSP Keymaps saat LSP aktif
local on_attach = function(_, bufnr)
  local opts = { noremap = true, silent = true, buffer = bufnr }
  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)      -- Go to definition
  vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)     -- Go to declaration
  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)      -- Show references
  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)            -- Hover documentation
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)  -- Rename symbol
  vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts) -- Code actions
  vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)    -- Previous diagnostic
  vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)    -- Next diagnostic
end

-- Konfigurasi LSP untuk setiap server
mason_lspconfig.setup_handlers({
  function(server_name)
    lspconfig[server_name].setup({
      on_attach = on_attach,
      capabilities = require("cmp_nvim_lsp").default_capabilities(), -- Integrasi dengan nvim-cmp
    })
  end,
})

-- Diagnostik UI yang lebih baik
vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})
