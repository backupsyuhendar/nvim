local map = vim.api.nvim_set_keymap
local opts = { noremap = true, silent = true }

-- Move to previous/next buffer
map('n', 'gp', '<Cmd>BufferPrevious<CR>', opts)  -- 'gp' = Go Previous
map('n', 'gn', '<Cmd>BufferNext<CR>', opts)      -- 'gn' = Go Next

-- Re-order buffer
map('n', 'g<', '<Cmd>BufferMovePrevious<CR>', opts)
map('n', 'g>', '<Cmd>BufferMoveNext<CR>', opts)

-- Go to specific buffer by number
map('n', 'g1', '<Cmd>BufferGoto 1<CR>', opts)
map('n', 'g2', '<Cmd>BufferGoto 2<CR>', opts)
map('n', 'g3', '<Cmd>BufferGoto 3<CR>', opts)
map('n', 'g4', '<Cmd>BufferGoto 4<CR>', opts)
map('n', 'g5', '<Cmd>BufferGoto 5<CR>', opts)
map('n', 'g6', '<Cmd>BufferGoto 6<CR>', opts)
map('n', 'g7', '<Cmd>BufferGoto 7<CR>', opts)
map('n', 'g8', '<Cmd>BufferGoto 8<CR>', opts)
map('n', 'g9', '<Cmd>BufferGoto 9<CR>', opts)
map('n', 'g0', '<Cmd>BufferLast<CR>', opts)

-- -- Close buffer
map('n', 'gq', '<Cmd>BufferClose<CR>', opts)

-- -- Pin/unpin buffer
-- map('n', 'gp', '<Cmd>BufferPin<CR>', opts)
--
--
-- -- Magic buffer-picking mode
-- map('n', 'gb', '<Cmd>BufferPick<CR>', opts)
-- map('n', 'gB', '<Cmd>BufferPickDelete<CR>', opts)
--
-- -- Sort buffers
-- map('n', 'gsb', '<Cmd>BufferOrderByBufferNumber<CR>', opts)
-- map('n', 'gsn', '<Cmd>BufferOrderByName<CR>', opts)
-- map('n', 'gsd', '<Cmd>BufferOrderByDirectory<CR>', opts)
-- map('n', 'gsl', '<Cmd>BufferOrderByLanguage<CR>', opts)
-- map('n', 'gsw', '<Cmd>BufferOrderByWindowNumber<CR>', opts)
