-- refactoring.lua
--
-- Provides facilities for efficiently refactoring code.

return {
  {
    'ThePrimeagen/refactoring.nvim',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-treesitter/nvim-treesitter',
    },
    -- Loaded on the first refactor key.
    keys = {
      {
        '<leader>re',
        function()
          require('refactoring').refactor 'Extract Function'
        end,
        mode = 'x',
        desc = 'Extract function',
      },
      {
        '<leader>rf',
        function()
          require('refactoring').refactor 'Extract Function To File'
        end,
        mode = 'x',
        desc = 'Extract function to file',
      },
      {
        '<leader>rv',
        function()
          require('refactoring').refactor 'Extract Variable'
        end,
        mode = 'x',
        desc = 'Extract variable',
      },
      {
        '<leader>rI',
        function()
          require('refactoring').refactor 'Inline Function'
        end,
        desc = 'Inline function',
      },
      {
        '<leader>ri',
        function()
          require('refactoring').refactor 'Inline Variable'
        end,
        mode = { 'n', 'x' },
        desc = 'Inline variable',
      },
      {
        '<leader>rb',
        function()
          require('refactoring').refactor 'Extract Block'
        end,
        desc = 'Extract block',
      },
      -- <leader>rB, not <leader>rbf, so <leader>rb doesn't have to wait for a possible `f`
      {
        '<leader>rB',
        function()
          require('refactoring').refactor 'Extract Block To File'
        end,
        desc = 'Extract block to file',
      },
    },
    opts = {},
  },
}
