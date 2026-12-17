if vim.g.did_load_mini_plugin then
  return
end
vim.g.did_load_mini_plugin = true

require('mini.files').setup()

vim.keymap.set('n', '<leader>e', function() MiniFiles.open(nil, false) end, { desc = 'File [e]xplorer (cwd)' })
vim.keymap.set('n', '<leader>E', function()
  local buf_path = vim.api.nvim_buf_get_name(0)
  if buf_path ~= '' and vim.fn.filereadable(buf_path) == 1 then
    MiniFiles.open(buf_path, false)
  else
    MiniFiles.open(nil, false)
  end
end, { desc = 'File [E]xplorer (current file)' })

