-- comment.lua
--
-- Plugins that manage comments.

return {
  -- Commenting itself is built in since Neovim 0.10: gc{motion}, gcc, gc in visual mode
  -- (it follows the language under the cursor, e.g. <template> vs <script> in .vue).
  -- Special syntax highlighting for special comment types (e.g. TODO, WARNING, NOTE, etc)
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },
}
