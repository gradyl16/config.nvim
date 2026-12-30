-- noice.lua
--
-- Replaces the cmdline, messages and popupmenu with prettier versions. Also shows LSP
-- progress; vim.notify popups are drawn by snacks.notifier (snacks.lua).

return {
  {
    'folke/noice.nvim',
    event = 'VeryLazy',
    opts = {
      lsp = {
        -- K uses Neovim's own vim.lsp.buf.hover (lsp.lua), which asks every attached server
        -- once and merges the results. noice's hover only showed the first reply, often an
        -- empty "No information available" from vue_ls/tailwindcss.
        hover = { enabled = false },
        -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
        override = {
          ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
          ['vim.lsp.util.stylize_markdown'] = true,
          ['cmp.entry.get_documentation'] = true, -- requires hrsh7th/nvim-cmp
        },
      },
      presets = {
        bottom_search = true, -- use a classic bottom cmdline for search
        command_palette = true, -- position the cmdline and popupmenu together
        long_message_to_split = true, -- long messages will be sent to a split
        inc_rename = true, -- enables an input dialog for inc-rename.nvim
        lsp_doc_border = true, -- add a border to hover docs and signature help
      },
      messages = {
        view = 'mini',
      },
    },
    dependencies = {
      'MunifTanjim/nui.nvim',
      -- noice uses snacks.notifier for vim.notify popups.
      'folke/snacks.nvim',
    },
  },
}
