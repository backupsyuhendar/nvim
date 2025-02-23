local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    lazypath
  })
end
vim.opt.rtp:prepend(lazypath)

-- 2. Load Plugins with Lazy.nvim
require("lazy").setup({
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
  { "nvim-tree/nvim-tree.lua", dependencies = { "nvim-tree/nvim-web-devicons" } },
  { "numToStr/Comment.nvim" },
  { "nvim-lualine/lualine.nvim" },
  { "romgrk/barbar.nvim" },
  { "chun-yang/auto-pairs" },
  { "ellisonleao/gruvbox.nvim" },
  { "SirVer/ultisnips" },
  { "honza/vim-snippets" },
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
  { "akinsho/toggleterm.nvim", version = "*" },
  { "nvim-tree/nvim-web-devicons" },
  { "lukas-reineke/indent-blankline.nvim" },
  { "iamcco/markdown-preview.nvim", build = "cd app && npx --yes yarn install" },
  { "lambdalisue/suda.vim" },
  -- { "pangloss/vim-javascript" },

  -- LSP & Autocomplete
  { "neovim/nvim-lspconfig" },
  { "hrsh7th/nvim-cmp" },             -- Plugin utama untuk autocomplete
  { "hrsh7th/cmp-nvim-lsp" },         -- Integrasi LSP ke nvim-cmp
  { "L3MON4D3/LuaSnip" },             -- Snippet engine
  { "saadparwaiz1/cmp_luasnip" },     -- Integrasi snippet ke nvim-cmp
  { "hrsh7th/cmp-buffer" },           -- Saran dari buffer
  { "hrsh7th/cmp-path" },             -- Autocomplete path
  { "williamboman/mason.nvim" },      -- Manajer LSP
  { "williamboman/mason-lspconfig.nvim" },
  { 'jose-elias-alvarez/null-ls.nvim' },
  { 'MunifTanjim/prettier.nvim' },
})

-- Load Core Configuration
require("plugins.treesitter")
require("plugins.nvim-tree")
require("plugins.lualine")
require("plugins.barbar")
require("plugins.gruvbox")
require("plugins.telescope")
require("plugins.lsp")
require("plugins.cmp")
require("plugins.mason")
require("plugins.prettier")
require("myconfig")
require("toggleterm").setup()
require("ibl").setup()
-- require("telescope").setup()






