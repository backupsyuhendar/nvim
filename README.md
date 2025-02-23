# My Config Neovim

![My Neovim](./images/ss1.jpg)
![My Neovim](./images/ss2.jpg)

My plugin:
```lua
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

  -- LSP & Autocomplete
  { "neovim/nvim-lspconfig" },
  { "hrsh7th/nvim-cmp" },
  { "hrsh7th/cmp-nvim-lsp" },         
  { "L3MON4D3/LuaSnip" },             
  { "saadparwaiz1/cmp_luasnip" },     
  { "hrsh7th/cmp-buffer" },           
  { "hrsh7th/cmp-path" },             
  { "williamboman/mason.nvim" },      
  { "williamboman/mason-lspconfig.nvim" },
  { 'jose-elias-alvarez/null-ls.nvim' },
  { 'MunifTanjim/prettier.nvim' },
```
