vim.pack.add({
  'https://github.com/ThePrimeagen/harpoon',
  -- Include plenary.nvim if you aren't already adding it elsewhere (e.g. for telescope)
  'https://github.com/nvim-lua/plenary.nvim',
})

vim.keymap.set('n', '<leader>z', function()
  require('harpoon.mark').add_file()
end, { desc = 'Harpoon: add file' })

vim.keymap.set('n', '<leader>ha', function()
  require('harpoon.ui').toggle_quick_menu()
end, { desc = 'Harpoon: toggle menu' })

vim.keymap.set('n', '<C-h>', function()
  require('harpoon.ui').nav_file(1)
end, { desc = 'Harpoon: file 1' })

vim.keymap.set('n', '<C-t>', function()
  require('harpoon.ui').nav_file(2)
end, { desc = 'Harpoon: file 2' })