-- venv-selector.lua
--
-- Pick and activate a Python environment (venv, conda, uv, poetry, pyenv, ...) for the
-- LSP, debugger and terminals. Its default searches already cover conda (~/.conda/envs,
-- ~/miniconda3, /opt/anaconda) and any `bin/python` under the project, so venvs with
-- custom names (e.g. `bottle-env`) are found without extra config.
return {
  'linux-cultist/venv-selector.nvim',
  dependencies = { 'neovim/nvim-lspconfig', 'folke/snacks.nvim' },
  ft = 'python', -- load for Python files so the cached venv is re-activated automatically
  keys = {
    { '<leader>vs', '<cmd>VenvSelect<cr>', desc = 'Select a Python venv' },
    { '<leader>vc', '<cmd>VenvSelectCached<cr>', desc = 'Use the cached venv for this project' },
  },
  opts = {
    options = {
      picker = 'snacks',
      -- By default it replaces vim.notify with its own wrapper, overriding snacks.notifier.
      override_notify = false,
    },
  },
}
