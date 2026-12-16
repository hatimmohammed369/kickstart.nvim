vim.cmd.colorscheme('peachpuff')

-- Disable <SPACE> key
vim.keymap.set('n', '<SPACE>', '<Nop>')

-- Use <SPACE> as leader key
vim.g.mapleader = " "
vim.g.localmapleader = " "

-- Make neovim act less like vi
vim.opt.compatible = false

-- Enable plugin Termdebug
vim.cmd('packadd termdebug')
vim.cmd [[ :tnoremap <Esc> <C-\><C-n> ]]

-- Store swaps
vim.opt.dir = "/home/hatim/.config/nvim/swap"

-- Store backups
vim.opt.backup = true
vim.opt.backupdir = "/home/hatim/.config/nvim/backup"

vim.opt.cindent = false
vim.opt.shiftwidth = 4
vim.opt.mouse = ''

vim.api.nvim_create_autocmd('TermOpen', {
    pattern = '*',
    command = 'startinsert!',
})

vim.opt.background = 'dark'
--vim.cmd.colorscheme('dracula')
vim.cmd('hi clear MatchParen')

--if vim.g.colors_name == 'dracula' then
--  vim.api.nvim_set_hl(0, 'CursorLine', { bg = '#222222' })
--end

-- Source other config files
require('hatim.autocommands')
require('hatim.keymaps')
require('hatim.options')
