vim.pack.add({
  'https://github.com/windwp/nvim-autopairs',
  -- Include nvim-cmp here only if you aren't already adding it elsewhere
  'https://github.com/hrsh7th/nvim-cmp',
})

require('nvim-autopairs').setup({})

-- Automatically add `(` after selecting a function or method
local ok, cmp = pcall(require, 'cmp')
if ok then
  local cmp_autopairs = require('nvim-autopairs.completion.cmp')
  cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())
end