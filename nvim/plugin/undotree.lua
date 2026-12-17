if vim.g.did_load_undotree_plugin then
  return
end
vim.g.did_load_undotree_plugin = true

vim.g.undotree_SetFocusWhenToggle = 1
vim.keymap.set('n', '<leader>u', vim.cmd.UndotreeToggle, { desc = 'Toggle [u]ndotree' })
