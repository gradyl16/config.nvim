-- dropbar.lua
--
-- Breadcrumbs (file path > symbol > symbol) in the winbar, from LSP or treesitter.
-- Replaces barbecue.nvim + nvim-navic (unmaintained since 2023). Every segment is
-- clickable/pickable: use <leader>; to jump through them with the keyboard.

return {
  {
    'Bekaboo/dropbar.nvim',
    event = { 'BufReadPost', 'BufNewFile' },
    keys = {
      {
        '<leader>;',
        function()
          require('dropbar.api').pick()
        end,
        desc = 'Pick symbols in winbar',
      },
    },
    opts = {},
  },
}
