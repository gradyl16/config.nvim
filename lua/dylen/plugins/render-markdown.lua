-- render-markdown.lua
--
-- A markdown previewer embedded directly into the working buffer.

return {
  'MeanderingProgrammer/render-markdown.nvim',
  ft = 'markdown',
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
  ---@module 'render-markdown'
  ---@type render.md.UserConfig
  opts = {
    -- LaTeX math rendering needs a converter (utftex or latex2text) that isn't installed;
    -- write LaTeX in .tex files with vimtex instead.
    latex = { enabled = false },
  },
}
