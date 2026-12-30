vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.breakindent = true
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.o.scrolloff = 4
vim.o.mousescroll = 'ver:1,hor:1' -- Way smoother scrolling
vim.o.smoothscroll = true -- Scroll wrapped lines line by line

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.undofile = true

vim.o.clipboard = 'unnamedplus' -- Use the system clipboard for yanking / pasting

vim.o.winborder = 'rounded'
vim.o.completeopt = 'fuzzy,menuone,noinsert,popup'

-- 9 out of 10 times I don't want the next line to be commented if current line is
vim.api.nvim_create_autocmd('FileType', {
    callback = function ()
        vim.opt_local.formatoptions:remove('o')
    end
})

vim.api.nvim_create_autocmd('TextYankPost', {
    callback = function ()
        vim.hl.on_yank()
    end
})

-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- optionally enable 24-bit colour
vim.opt.termguicolors = true
