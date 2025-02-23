local cmp = require("cmp")
local luasnip = require("luasnip")

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),  -- Buka popup autocomplete
    ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Enter untuk pilih
    ["<Tab>"] = cmp.mapping.select_next_item(), -- Tab untuk ke bawah
    ["<S-Tab>"] = cmp.mapping.select_prev_item(), -- Shift+Tab ke atas
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "luasnip" },
    { name = "buffer" },
    { name = "path" },
  }),
})
