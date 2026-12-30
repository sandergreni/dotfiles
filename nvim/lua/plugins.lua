vim.pack.add({
    'https://github.com/folke/tokyonight.nvim',
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/nvim-tree/nvim-tree.lua',
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/nvim-lua/plenary.nvim', -- This is here due telescope depending upon it, I think this can be resolved in a cleaner way...
    'https://github.com/nvim-telescope/telescope.nvim'
})

require('tokyonight').setup({
    style = 'night',
    transparent = true,
    styles = { floats = 'transparent' }
})
vim.cmd.colorscheme('tokyonight')

---@type nvim_tree.config
local nvim_tree_config = {
    sort = { sorter = "case_sensitive" },
    view = { width = 30 },
    renderer = { group_empty = true },
    filters = { dotfiles = true }
}
require("nvim-tree").setup(nvim_tree_config)

require('nvim-treesitter').install({ 'make', 'bash' })
vim.api.nvim_create_autocmd('FileType', {
    callback = function ()
        pcall(vim.treesitter.start)
    end
})
