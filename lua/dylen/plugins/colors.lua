-- colors.lua
--
-- Define all color scheme plugins

return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000,
    init = function()
      vim.cmd.colorscheme 'catppuccin-mocha'
    end,
  },
  {
    'binhtran432k/dracula.nvim',
  },
  { 'folke/tokyonight.nvim' }, -- sick neon theme
}
