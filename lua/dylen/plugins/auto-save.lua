-- auto-save.lua
--
-- Writes the buffer when leaving insert mode, after text changes and on focus loss.
-- okuuva/auto-save.nvim is the maintained fork of pocco81/auto-save.nvim (and, unlike it,
-- doesn't print "AutoSave: saved at ..." on every write).

return {
  {
    'okuuva/auto-save.nvim',
    cmd = 'ASToggle', -- toggle auto-save
    event = { 'InsertLeave', 'TextChanged' },
    opts = {},
  },
}
