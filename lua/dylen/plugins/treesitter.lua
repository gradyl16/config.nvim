-- tresitter.lua
--
-- Treesitter support plugins. Highlight, edit, and navigate code.
return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    lazy = false,
    branch = 'main',
    config = function()
      -- [[ Configure Treesitter ]] See `:help nvim-treesitter`
      --
      local languages = {
        'html',
        'css',
        'lua',
        'javascript',
        'typescript',
        'java',
        'jsx',
        'tsx',
        'vue',
        'astro',
        'markdown',
        'markdown_inline',
        'latex',
        'python',
        'rust',
        'c',
      }

      -- Parsers other plugins rely on, without turning on Treesitter for their filetypes here:
      --  regex: noice cmdline + snacks.picker highlighting
      --  yaml: render-markdown (front matter)
      --  bash, vim, vimdoc: noice cmdline / hover docs injections
      --  scss: <style lang="scss"> blocks in .vue files
      local extra_parsers = { 'regex', 'yaml', 'bash', 'vim', 'vimdoc', 'scss' }

      require('nvim-treesitter').install(vim.list_extend(vim.deepcopy(languages), extra_parsers))

      -- Start Treesitter automatically
      vim.api.nvim_create_autocmd('FileType', {
        pattern = languages,
        callback = function()
          -- syntax highlighting, provided by Neovim
          vim.treesitter.start()
          -- folds come from nvim-ufo (nvim-ufo.lua)
          -- indentation, provided by nvim-treesitter
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })

      -- There are additional nvim-treesitter modules that you can use to interact
      -- with nvim-treesitter. You should go explore a few and see what interests you:
      --
      --    - Incremental selection: Included, see `:help nvim-treesitter-incremental-selection-mod`
      --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
      --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
    end,
  },

}
