---@mod user.lsp
---
---@brief [[
---LSP related functions
---@brief ]]

local M = {}

---Gets a 'ClientCapabilities' object, describing the LSP client capabilities
---Extends the object with capabilities provided by plugins.
---@return lsp.ClientCapabilities
function M.make_client_capabilities()
  local capabilities = vim.lsp.protocol.make_client_capabilities()
  -- Add com_nvim_lsp capabilities
  local cmp_lsp = require('cmp_nvim_lsp')
  local cmp_lsp_capabilities = cmp_lsp.default_capabilities()
  capabilities = vim.tbl_deep_extend('keep', capabilities, cmp_lsp_capabilities)
  -- Add any additional plugin capabilities here.
  -- Make sure to follow the instructions provided in the plugin's docs.
  return capabilities
end

---@param bufnr integer?
function M.setup_biome(bufnr)
  if vim.fn.executable('biome') ~= 1 then
    return
  end

  bufnr = bufnr or vim.api.nvim_get_current_buf()
  local root_dir = vim.fs.root(bufnr, { 'biome.json', 'biome.jsonc', '.git' }) or vim.fn.getcwd()

  vim.lsp.start({
    name = 'biome',
    cmd = { 'biome', 'lsp-proxy' },
    root_dir = root_dir,
    capabilities = M.make_client_capabilities(),
  })
end

function M.setup_emmet(bufnr)
  if vim.fn.executable('emmet-language-server') ~= 1 then
    return
  end

  bufnr = bufnr or vim.api.nvim_get_current_buf()
  local root_dir = vim.fs.root(bufnr, { 'flake.nix', '.git' }) or vim.fn.getcwd()

  vim.lsp.start({
    name = 'emmet_language_server',
    cmd = { 'emmet-language-server', '--stdio' },
    root_dir = root_dir,
    capabilities = M.make_client_capabilities(),
  })
end

return M
