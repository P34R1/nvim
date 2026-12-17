if vim.g.did_load_grapple_plugin then
  return
end
vim.g.did_load_grapple_plugin = true

require('grapple').setup()

vim.keymap.set('n', '<leader>m', function() require('grapple').toggle() end, { desc = 'Grapple [m]ark file' })
vim.keymap.set('n', '<leader>M', function() require('grapple').toggle_tags() end, { desc = 'Grapple [M]enu' })

for i = 1, 4 do
  vim.keymap.set('n', '<leader>' .. i, function() require('grapple').select({ index = i }) end, { desc = 'which_key_ignore' })
end
