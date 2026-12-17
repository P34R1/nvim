if vim.g.did_load_snipe_plugin then
  return
end
vim.g.did_load_snipe_plugin = true

require('snipe').setup()

vim.keymap.set('n', '<leader>s', function()
  require('snipe').open_buffer_menu()
end, { desc = '[s]nipe buffer menu' })
