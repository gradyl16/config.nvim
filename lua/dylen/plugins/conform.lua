-- conform.lua
--
-- NOTE: This plugin can be annoying if you have on autosave.
-- Since I have autosave enabled, I do not format on save as it is too disruptive.
return {
  { -- Provides autoformatting capabilities.
    'stevearc/conform.nvim',
    lazy = false,
    keys = {
      {
        -- <leader>cf, not <leader>f: <leader>f is the [F]ind group, so a bare <leader>f
        -- always had to wait to see if a find key followed.
        '<leader>cf',
        function()
          require('conform').format { async = true, lsp_format = 'fallback' }
        end,
        mode = '',
        desc = '[F]ormat buffer',
      },
    },
    opts = {
      -- format_on_save = function(bufnr)
      --   -- Disable "format_on_save lsp_fallback" for languages that don't
      --   -- have a well standardized coding style. You can add additional
      --   -- languages here or re-enable it for the disabled ones.
      --   local disable_filetypes = { c = true, cpp = true }
      --   return {
      --     timeout_ms = 500,
      --     lsp_fallback = not disable_filetypes[vim.bo[bufnr].filetype],
      --   }
      -- end,
      formatters_by_ft = {
        markdown = { 'prettier' },
        vue = { 'prettier' },
        javascript = { 'prettier' },
        typescript = { 'prettier' },
        yaml = { 'prettier' },
        html = { 'prettier' },
        lua = { 'stylua' },
        rust = { 'rustfmt' },
        tex = { 'tex-fmt' },
        python = { 'isort', 'black' },
        sh = { 'shfmt' },
      },
    },
  },
}
