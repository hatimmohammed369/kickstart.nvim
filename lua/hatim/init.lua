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

local base = vim.fn.stdpath('state')
local swap_dir = vim.fs.joinpath(base, 'swap')
local backup_dir = vim.fs.joinpath(base, 'backup')

vim.fn.mkdir(swap_dir, 'p')
vim.fn.mkdir(backup_dir, 'p')

-- Store swaps
vim.opt.directory = swap_dir

-- Store backups
vim.opt.backup = true
vim.opt.backupdir = backup_dir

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
