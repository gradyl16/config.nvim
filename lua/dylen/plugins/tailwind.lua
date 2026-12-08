-- tailwind-tools.lua
--
-- Enable language support for Tailwind CSS.
return {
  "luckasRanarison/tailwind-tools.nvim",
  name = "tailwind-tools",
  build = ":UpdateRemotePlugins",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-telescope/telescope.nvim",
    "neovim/nvim-lspconfig",
  },
  opts = {
    -- Don't let tailwind-tools set up the server through the deprecated
    -- require('lspconfig') API; tailwindcss is enabled in lsp.lua instead.
    server = { override = false },
  },
}
