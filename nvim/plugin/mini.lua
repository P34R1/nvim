if vim.g.did_load_mini_plugin then
  return
end
vim.g.did_load_mini_plugin = true

require('mini.align').setup() -- ga
require('mini.bracketed').setup()
require('mini.pairs').setup()
require('mini.surround').setup() -- sa, sd, sr, sh

-- icons
require('mini.icons').setup()
MiniIcons.mock_nvim_web_devicons()

-- files
local files = require('mini.files')
files.setup()
vim.keymap.set('n', '<leader>e', function() files.open(nil, false) end, { desc = 'File [e]xplorer (cwd)' })
vim.keymap.set('n', '<leader>E', function()
  local buf_path = vim.api.nvim_buf_get_name(0)
  if buf_path ~= '' and vim.fn.filereadable(buf_path) == 1 then
    files.open(buf_path, false)
  else
    files.open(nil, false)
  end
end, { desc = 'File [E]xplorer (current file)' })

-- starter
local starter = require('mini.starter')
starter.setup({
  header = '',
  evaluate_single = true,

  items = {
    starter.sections.recent_files(5, true, true),
    { name = 'Explore files (mini.files)', action = function() files.open() end, section = 'Actions' },
    { name = 'Find file', action = 'Telescope find_files', section = 'Actions' },
    { name = 'Live grep', action = 'Telescope live_grep', section = 'Actions' },
    { name = 'New buffer', action = 'enew', section = 'Actions' },
    { name = 'Quit', action = 'qall', section = 'Actions' },
  },

  content_hooks = {
    starter.gen_hook.adding_bullet('  '),
    starter.gen_hook.aligning('center', 'center'),
  },

  footer = '',
})

