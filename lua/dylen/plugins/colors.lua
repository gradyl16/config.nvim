-- colors.lua
--
-- Define all color scheme plugins

return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000,
    init = function()
      vim.cmd.colorscheme 'catppuccin-macchiato'
    end,
  },
  {
    'binhtran432k/dracula.nvim',
    lazy = false,
    opts = {},
  },
  { 'folke/tokyonight.nvim' }, -- sick neon theme
}
