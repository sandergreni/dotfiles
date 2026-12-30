vim.g.mapleader = ' '

vim.keymap.set('n', '<C-S>', '<cmd>wall<CR>', { desc = 'Save all modified buffers' })
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })
vim.keymap.set('n', 'n', 'nzz', { desc = 'Centered cursor while jumping next' })
vim.keymap.set('n', 'N', 'Nzz', { desc = 'Centered cursor while jumping prev' })

vim.keymap.set('n', '<leader>m', '<cmd>make<CR>', { desc = 'Run [m]ake' })

vim.keymap.set('i', '<CR>',
  function()
    return vim.fn.pumvisible() == 1 and '<C-e><CR>' or '<CR>'
  end,
  { expr = true, desc = "Don't accept autocompletes when trying to enter a new line" }
)

