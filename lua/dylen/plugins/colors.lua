-- colors.lua
--
-- Color scheme: catppuccin frappé (kitty and zellij use frappé too).

return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    lazy = false,
    priority = 1000,
    init = function()
      -- catppuccin finds installed plugins (for its integrations) through lazy.nvim and
      -- also through vim.pack.get(). This config doesn't use vim.pack, and that call creates
      -- an empty ~/.local/share/nvim/site/pack/core, which lazy.nvim and vim.pack then warn
      -- about in :checkhealth. Hide vim.pack from it while the colorscheme loads.
      local pack_get = vim.pack.get
      vim.pack.get = function()
        return {}
      end
      require('catppuccin').setup {
        integrations = {
          lualine = {
            -- Middle of the statusline on the editor background (default: mantle, which only
            -- matched when the explorer was open), so the mode/position bubbles stand out.
            all = function(c)
              return {
                normal = { c = { bg = c.base } },
                inactive = { a = { bg = c.base }, b = { bg = c.base }, c = { bg = c.base } },
              }
            end,
          },
        },
      }
      vim.cmd.colorscheme 'catppuccin-frappe'
      vim.pack.get = pack_get
    end,
  },
}
