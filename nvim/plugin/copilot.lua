require('copilot').setup({
  panel = { enabled = false },
  suggestion = {
    enabled = true,
    auto_trigger = true,
    keymap = {
      accept = '<M-l>', -- Alt+L
      next = '<M-\\>',  -- Alt+\
    },
  },
})

require('CopilotChat').setup({
  model = 'auto',
  trusted_tools = { 'file', 'glob', 'grep' },
  window = {
    layout = 'vertical',
    width = 0.4,
  },
})

vim.keymap.set({ 'n', 'v' }, '<leader>cc', '<cmd>CopilotChatToggle<cr>', {
  desc = 'Toggle Copilot Chat',
})
