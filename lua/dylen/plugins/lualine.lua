-- lualine.lua
--
-- Statusline: one global line (laststatus=3) in a "bubble" style. Colors come from catppuccin
-- (colors.lua sets the middle section to the editor background so it blends in whether or not
-- the explorer is open).

return {
  {
    'nvim-lualine/lualine.nvim',
    event = 'VeryLazy',
    init = function()
      vim.o.laststatus = 3 -- one statusline for the whole window, not one per split
    end,
    opts = function()
      local C = require('catppuccin.palettes').get_palette()

      -- Names of the LSP servers attached to the current buffer (formatters/linters excluded).
      local function lsp_clients()
        local names = {}
        for _, client in ipairs(vim.lsp.get_clients { bufnr = 0 }) do
          if client.name ~= 'stylua' then
            names[#names + 1] = client.name
          end
        end
        return #names > 0 and (' ' .. table.concat(names, ' ')) or ''
      end

      local function not_picker()
        return not vim.bo.filetype:match '^snacks_picker'
      end

      local gap = {
        function()
          return ' '
        end,
        padding = 0,
        color = { bg = C.base },
        separator = '',
      }

      return {
        options = {
          theme = 'catppuccin-nvim', -- follows the active catppuccin flavour (frappé)
          globalstatus = true,
          component_separators = '',
          section_separators = '',
          disabled_filetypes = { statusline = { 'snacks_dashboard' } },
          refresh = { statusline = 1000 },
        },
        sections = {
          lualine_a = { { 'mode', icon = '', separator = { left = '', right = '' } } },
          lualine_b = {
            gap,
            { 'branch', icon = '', separator = { left = '', right = '' } },
            gap,
            { 'diff', symbols = { added = ' ', modified = ' ', removed = ' ' }, separator = { left = '', right = '' } },
          },
          lualine_c = {
            { 'filetype', icon_only = true, padding = { left = 2, right = 0 }, cond = not_picker },
            {
              -- The explorer/picker windows have no file name ("[No Name]"); label them instead.
              function()
                return '󰙅 Explorer'
              end,
              cond = function()
                return not not_picker()
              end,
              padding = { left = 2, right = 1 },
            },
            {
              'filename',
              cond = not_picker,
              path = 1, -- relative to the project
              symbols = { modified = '●', readonly = '', unnamed = '[No Name]', newfile = '[New]' },
            },
            {
              'diagnostics',
              symbols = { error = ' ', warn = ' ', info = ' ', hint = '󰌵 ' },
            },
          },
          lualine_x = {
            {
              -- "recording @q" (noice handles messages, and 'showmode' is off)
              function()
                return require('noice').api.status.mode.get()
              end,
              cond = function()
                return package.loaded.noice and require('noice').api.status.mode.has()
              end,
              color = { fg = C.peach },
            },
            { lsp_clients, color = { fg = C.base, bg = C.pink }, separator = { left = '', right = '' } },
          },
          lualine_y = { gap, { 'progress', separator = { left = '', right = '' } }, gap },
          lualine_z = { { 'location', separator = { left = '', right = '' } } },
        },
        inactive_sections = {
          lualine_c = { 'filename' },
          lualine_x = { 'location' },
        },
      }
    end,
  },
}
