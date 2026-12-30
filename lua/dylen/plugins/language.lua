-- vimtex.lua
--
-- Enables latex support for Neovim.

return {
  {
    'lervag/vimtex',
    lazy = false,
    init = function()
      -- 'zathura' needs xdotool for forward search, which is X11-only; 'zathura_simple'
      -- works on Wayland (Hyprland).
      vim.g.vimtex_view_method = 'zathura_simple'
    end,
  },
}
