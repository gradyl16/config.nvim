-- lualine.lua
--
-- A simple bufferline.

return {
  {
    'nvim-lualine/lualine.nvim',
    opts = {
      options = {
        theme = 'catppuccin-mocha',
        refresh = {
          statusline = 1000,
        },
      },
    },
  },
}
