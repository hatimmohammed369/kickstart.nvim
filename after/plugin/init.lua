require 'hatim'

vim.api.nvim_create_autocmd({ 'User', 'BufWritePost', 'BufReadPost', 'BufWinEnter' }, {
    pattern = 'GitSignsUpdate',
    callback = function()
        vim.cmd('redrawstatus')
    end
})

vim.keymap.set('n', '<leader>te', vim.cmd.Telescope)
vim.keymap.set('n', '<leader>gg', vim.cmd.Git)
vim.keymap.set('n', '<leader>ww', vim.cmd.w)

vim.cmd.colorscheme("dracula")
vim.cmd(":hi CursorLine guibg=#222222") -- darken cursor line

-- Do LSP format on current buffer
vim.keymap.set("n", "<leader>f", function()
    vim.lsp.buf.format()
end)
