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

      -- Folded lines keep their syntax highlighting; add how many lines are hidden.
      local function fold_text(virt_text, lnum, end_lnum, width, truncate)
        local result = {}
        local suffix = ('  󰁂 %d lines '):format(end_lnum - lnum)
        local target = width - vim.fn.strdisplaywidth(suffix)
        local cur = 0
        for _, chunk in ipairs(virt_text) do
          local text, hl = chunk[1], chunk[2]
          local w = vim.fn.strdisplaywidth(text)
          if cur + w < target then
            table.insert(result, chunk)
          else
            text = truncate(text, target - cur)
            table.insert(result, { text, hl })
            w = vim.fn.strdisplaywidth(text)
            if cur + w < target then
              suffix = suffix .. (' '):rep(target - cur - w)
            end
            break
          end
          cur = cur + w
        end
        table.insert(result, { suffix, 'MoreMsg' })
        return result
      end

      require('ufo').setup { fold_virt_text_handler = fold_text }
    end,
  },
}
