vim.pack.add({
  'https://github.com/folke/tokyonight.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/nvim-tree/nvim-tree.lua',
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/nvim-lua/plenary.nvim', -- This is here due telescope depending upon it, I think this can be resolved in a cleaner way...
  'https://github.com/nvim-telescope/telescope.nvim',
})

local map = vim.keymap.set

require('tokyonight').setup({
  style = 'night',
  transparent = true,
  styles = { floats = 'transparent' },
})
vim.cmd.colorscheme('tokyonight')

---@type nvim_tree.config
local nvim_tree_config = {
  sort = { sorter = "case_sensitive", },
  view = { width = 30, },
  renderer = { group_empty = true, },
  filters = { dotfiles = true, },
}
require("nvim-tree").setup(nvim_tree_config)

require('nvim-treesitter').install({ 'make', 'bash' })
vim.api.nvim_create_autocmd('FileType', {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

-- nvimtree
map("n", "<C-n>", "<cmd>NvimTreeToggle<CR>", { desc = "nvimtree toggle window" })
map("n", "<leader>e", "<cmd>NvimTreeFocus<CR>", { desc = "nvimtree focus window" })

local builtin = require('telescope.builtin')
map('n', '<leader><leader>', builtin.buffers, { desc = 'Search buffers' })
map('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
map('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch with [G]rep' })
map('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
map('n', '<leader>sm', function()
  builtin.man_pages({
    sections = { 'ALL' },
    -- Way faster than the default
    man_cmd = {
      'sh',
      '-c',
      [[s=123; manpath -q | tr : '\n' | while read -r d; do ls -f "$d"/man[$s] 2>/dev/null; done | sed -n "s/\.\([$s]\)\$/(\1) - /p" | sort -u]],
    },
  })
end, { desc = '[S]earch [M]an pages' })

