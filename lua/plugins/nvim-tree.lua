require("nvim-tree").setup({
  view = {
    width = 30,
    side = "left",
  },
  renderer = {
    root_folder_label = function(path)
      return vim.fn.fnamemodify(path, ":t")  -- Hanya menampilkan nama folder root
    end,
    icons = {
      show = {
        git = true,
        folder = true,
        file = true,
        folder_arrow = true,
      },
	  glyphs = {
        folder = {
          arrow_closed = "",  -- Ikon saat folder tertutup
          arrow_open = "",    -- Ikon saat folder terbuka
        },
      },
    },
  },
  update_focused_file = {
    enable = true,
    update_cwd = true,
  },
})


vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>e", ":NvimTreeFocus<CR>", { noremap = true, silent = true })
