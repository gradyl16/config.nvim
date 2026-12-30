local command = vim.api.nvim_command
local create_autocmd = vim.api.nvim_create_autocmd
local create_augroup = vim.api.nvim_create_augroup

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Briefly highlight yanked (copied) and pasted text
--  Try it with `yap` or `p` in normal mode
--  See `:help vim.hl.hl_op()`
create_autocmd({ 'TextYankPost', 'TextPutPost' }, {
  desc = 'Highlight yanked and pasted text',
  group = create_augroup('highlight-yank-put', { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

-- Automatically enter terminal insert mode when opening a terminal
command 'autocmd TermOpen * setlocal nonumber norelativenumber'
command 'autocmd FileType oil setlocal nonumber norelativenumber'

-- Handle existing swap files without the interactive E325 prompt, which
-- errors when a file is opened from a Lua callback (e.g. snacks explorer).
--   * owner process gone + no unsaved changes -> delete the stale swap file
--   * owner process gone + unsaved changes    -> open read-only, hint :recover
--   * owner still running                     -> leave Neovim's default
vim.api.nvim_create_autocmd('SwapExists', {
  group = vim.api.nvim_create_augroup('dylen_swapfile', { clear = true }),
  callback = function()
    local info = vim.fn.swapinfo(vim.v.swapname)
    if info.error then
      return
    end
    local alive = info.pid ~= 0 and vim.uv.kill(info.pid, 0) == 0
    if alive then
      return
    end
    if info.dirty == 0 then
      vim.v.swapchoice = 'd'
    else
      vim.v.swapchoice = 'o'
      vim.schedule(function()
        vim.notify(
          'Swap file has unsaved changes from a crashed session; opened read-only. Use :recover to restore, or delete '
            .. vim.v.swapname,
          vim.log.levels.WARN
        )
      end)
    end
  end,
})
