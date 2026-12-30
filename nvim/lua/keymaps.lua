vim.g.mapleader = ' '

vim.keymap.set('n', '<C-S>', '<cmd>wall<CR>', { desc = 'Save all modified buffers' })
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })
vim.keymap.set('n', 'n', 'nzz', { desc = 'Centered cursor while jumping next' })
vim.keymap.set('n', 'N', 'Nzz', { desc = 'Centered cursor while jumping prev' })

vim.keymap.set('n', '<leader>m', '<cmd>make<CR>', { desc = 'Run [m]ake' })

vim.keymap.set('i', '<CR>', function ()
    return vim.fn.pumvisible() == 1 and '<C-e><CR>' or '<CR>'
end, { expr = true, desc = "Don't accept autocompletes when trying to enter a new line" }
)

-- nvimtree
vim.keymap.set("n", "<C-n>", "<cmd>NvimTreeToggle<CR>", { desc = "nvimtree toggle window" })
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeFocus<CR>", { desc = "nvimtree focus window" })

-- telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = 'Search buffers' })
vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch with [G]rep' })
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader>sm', function ()
    builtin.man_pages({
        sections = { 'ALL' },
        -- Way faster than the default
        man_cmd = {
            'sh',
            '-c',
            [[s=123; manpath -q | tr : '\n' | while read -r d; do ls -f "$d"/man[$s] 2>/dev/null; done | sed -n "s/\.\([$s]\)\$/(\1) - /p" | sort -u]]
        }
    })
end, { desc = '[S]earch [M]an pages' }
)
