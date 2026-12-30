-- persistence.lua
--
-- Save sessions.
-- Especially useful for me when I misconfigure something and
-- have to kill neovim before the OOM killer does.

-- Load the session saved for the current directory, and say so when there isn't one
-- (persistence.load() silently does nothing in that case).
local function load_cwd_session()
  local p = require 'persistence'
  local file = p.current()
  if vim.fn.filereadable(file) == 0 then
    file = p.current { branch = false }
  end
  if vim.fn.filereadable(file) == 0 then
    vim.notify(
      'No session saved for ' .. vim.fn.fnamemodify(vim.fn.getcwd(), ':~') .. '. Use <leader>pS to pick one.',
      vim.log.levels.WARN,
      { title = 'Persistence' }
    )
    return
  end
  p.load()
end

return {
  {
    'folke/persistence.nvim',
    event = 'BufReadPre', -- this will only start session saving when an actual file was opened
    keys = {
      { '<leader>ps', load_cwd_session, desc = 'Load the session for this directory' },
      {
        '<leader>pS',
        function()
          require('persistence').select()
        end,
        desc = 'Select a session to load',
      },
      {
        '<leader>pl',
        function()
          require('persistence').load { last = true }
        end,
        desc = 'Load the last session',
      },
      {
        '<leader>pd',
        function()
          require('persistence').stop()
        end,
        desc = "Stop Persistence (don't save this session on exit)",
      },
    },
    opts = {
      dir = vim.fn.stdpath 'config' .. '/session/',
    },
    config = function(_, opts)
      -- What a session stores. persistence.nvim has no `options` setting any more (it uses
      -- Neovim's 'sessionoptions'), so set it here. Left out on purpose:
      --   blank    - saved the snacks explorer/picker as an empty window on restore
      --   folds    - restored manual folds that no longer match the file
      --   help, terminal - not worth restoring
      vim.opt.sessionoptions = { 'buffers', 'curdir', 'tabpages', 'winsize' }

      require('persistence').setup(opts)

      vim.api.nvim_create_autocmd('User', {
        pattern = 'PersistenceSavePre',
        group = vim.api.nvim_create_augroup('dylen_persistence', { clear = true }),
        callback = function()
          -- `nvim .` leaves the directory as a buffer and in the argument list; restoring
          -- those reopens the explorer when you land on that buffer. Drop them.
          for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            local name = vim.api.nvim_buf_get_name(buf)
            if name ~= '' and vim.fn.isdirectory(name) == 1 then
              pcall(vim.api.nvim_buf_delete, buf, { force = true })
            end
          end
          pcall(vim.cmd, 'silent! %argdelete')
        end,
      })
    end,
  },
}
