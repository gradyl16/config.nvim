-- which-key.lua
--
-- Manages descriptions and mappings for when I inevitably forget them.

return {
  { -- Useful plugin to show you pending keybinds.
    'folke/which-key.nvim',
    event = 'VimEnter', -- Sets the loading event to 'VimEnter'
    opts = {
      preset = 'helix',
    },
    config = function(_, opts) -- This is the function that runs, AFTER loading
      require('which-key').setup(opts)

      -- Document existing key chains (in normal and visual mode, since some chains such as
      -- <leader>r, <leader>s and <leader>g have visual-mode mappings too).
      require('which-key').add {
        mode = { 'n', 'x' },
        { '<leader>b', group = '[B]uffer' },
        { '<leader>c', group = '[C]ode' },
        { '<leader>d', group = '[D]ocument' },
        { '<leader>f', group = '[F]ind' },
        { '<leader>g', group = '[G]it' },
        { '<leader>h', group = 'Git [H]unk' },
        { '<leader>H', group = '[H]arpoon' },
        { '<leader>p', group = 'Session [P]ersistence' },
        { '<leader>r', group = '[R]efactor' },
        { '<leader>s', group = '[S]earch' },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>u', group = '[U]I toggles' },
        { '<leader>v', group = '[V]env Select' },
        { '<leader>w', group = '[W]orkspace' },
        { '<leader>x', group = 'E[x]amine Trouble' },
      }
    end,
  },
}
