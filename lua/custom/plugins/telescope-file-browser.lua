vim.pack.add({
  'https://github.com/nvim-telescope/telescope-file-browser.nvim',
  -- Include these if they aren't already added earlier in your config
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
})

local telescope = require('telescope')
local fb_actions = telescope.extensions.file_browser.actions

telescope.setup({
  extensions = {
    file_browser = {
      theme = 'dropdown',
      hijack_netrw = true,
      mappings = {
        ['n'] = {
          ['%'] = fb_actions.create,
          ['-'] = fb_actions.goto_parent_dir,
        },
      },
    },
  },
})

telescope.load_extension('file_browser')

local function telescope_buffer_dir()
  return vim.fn.expand('%:p:h')
end

vim.keymap.set('n', '<leader>tx', function()
  telescope.extensions.file_browser.file_browser({
    path = '%:p:h',
    cwd = telescope_buffer_dir(),
    respect_git_ignore = false,
    hidden = true,
    grouped = true,
    previewer = false,
    initial_mode = 'normal',
  })
end, { desc = 'Telescope: file browser' })