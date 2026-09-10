-- Binaries are installed by mason.nvim (use :Mason to manage them).
-- Servers are configured and started with Neovim's native LSP API (0.11+).
require('mason').setup()

local lsp_capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Applies to every server enabled below
vim.lsp.config('*', {
  capabilities = lsp_capabilities,
})

local servers = {
  'solargraph',
  'rust_analyzer',
  'ts_ls',
}

vim.lsp.enable(servers)

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('custom_lsp_attach', { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, remap = false, desc = desc })
    end

    map("n", "gd", vim.lsp.buf.definition, 'Go to definition')
    map("n", "K", vim.lsp.buf.hover, 'Show description')
    map("n", "<leader>vws", vim.lsp.buf.workspace_symbol)
    map("n", "<leader>vd", vim.diagnostic.open_float)
    map("n", "[d", vim.diagnostic.goto_next)
    map("n", "]d", vim.diagnostic.goto_prev)
    map("n", "<leader>vca", vim.lsp.buf.code_action)
    map("n", "<leader>vrr", vim.lsp.buf.references, 'Find references')
    map("n", "<leader>vrn", vim.lsp.buf.rename, 'Rename refactoring')
    map("i", "<C-h>", vim.lsp.buf.signature_help)
  end,
})

for server_name, config in pairs(servers) do
  if not vim.tbl_isempty(config) then
    vim.lsp.config(server_name, config)
  end
end
