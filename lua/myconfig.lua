-- Editor Options
vim.opt.number = true        -- Show line numbers
vim.opt.relativenumber = true -- Relative line numbers
vim.opt.clipboard = "unnamedplus" -- Copy-paste ke clipboard sistem
vim.opt.mouse = "a"          -- Aktifkan mouse
vim.opt.tabstop = 4          -- Tab = 4 spasi
vim.opt.shiftwidth = 4       -- Indent = 4 spasi
vim.opt.smartindent = true   -- Auto indentasi
vim.opt.autoindent = true
vim.opt.encoding = "utf-8"   -- Set encoding
vim.opt.laststatus = 2       -- Selalu tampilkan status bar
vim.opt.showtabline = 2      -- Tampilkan tab bar
vim.opt.wrap = false         -- Nonaktifkan line wrap
vim.opt.cursorline = true    -- Sorot baris aktif

-- Keymaps
vim.keymap.set("n", "<C-t>", ":ToggleTerm<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<C-s>", ":w<CR>", { noremap = true, silent = true })

-- Navigasi Window
vim.keymap.set("n", "gh", "<C-W>h", { noremap = true })
vim.keymap.set("n", "gj", "<C-W>j", { noremap = true })
vim.keymap.set("n", "gk", "<C-W>k", { noremap = true })
vim.keymap.set("n", "gl", "<C-W>l", { noremap = true })

-- Resize window
vim.keymap.set("n", "<C-h>", ":vertical resize -3<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<C-l>", ":vertical resize +3<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<C-k>", ":resize +3<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<C-j>", ":resize -3<CR>", { noremap = true, silent = true })

-- Auto Commands
-- Remember last cursor position
vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = "*",
  command = [[if line("'\"") > 0 && line("'\"") <= line("$") | execute "normal! g`\"" | endif]],
})

-- Highlight saat search
vim.opt.hlsearch = true

-- Markdown Preview
-- vim.api.nvim_create_user_command("Prettier", "CocCommand prettier.forceFormatDocument", {})
