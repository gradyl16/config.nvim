-- nvim-ufo.lua
--
-- Adds better support for folding.

return {
  {
    'kevinhwang91/nvim-ufo',
    dependencies = { 'kevinhwang91/promise-async' },
    config = function()
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99
      vim.o.foldenable = true

      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities.textDocument.foldingRange = {
        dynamicRegistration = false,
        lineFoldingOnly = true,
      }
      -- Advertise folding-range support to every LSP server.
      vim.lsp.config('*', { capabilities = capabilities })

      require('ufo').setup()
    end,
  },
}
