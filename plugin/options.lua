-- See `:help opt`
local opt = vim.opt

-- [[ Setting options ]]
--  For more options, you can see `:help option-list`

-- Disable the mouse
opt.mouse = ''

-- Set highlight on search, but clear on pressing <Esc> in normal mode
opt.hlsearch = true

-- Line numbers (with offsets) as default
opt.number = true
opt.relativenumber = true

-- Don't show the mode, since it's already in the status line
opt.showmode = false

-- Sync clipboard between OS and Neovim.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
opt.clipboard = 'unnamedplus'

-- Enable break indent
opt.breakindent = true

-- Save undo history
opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
opt.ignorecase = true
opt.smartcase = true

-- Keep signcolumn on by default
opt.signcolumn = 'yes'

-- (Times below are in ms)
-- Decrease update time
opt.updatetime = 250

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
opt.timeoutlen = 300

-- Configure how new splits should be opened
opt.splitright = true
opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
opt.list = true
opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

opt.wrap = true
opt.linebreak = true

opt.tabstop = 2
opt.shiftwidth = 2

-- Preview substitutions live, as you type!
opt.inccommand = 'split'

-- Show which line your cursor is on
opt.cursorline = true

-- Rounded border on every floating window (hover, signature help, diagnostics, ...)
opt.winborder = 'rounded'
opt.pumborder = 'rounded'

opt.fillchars:append { eob = ' ', fold = ' ', diff = '╱' }

-- Minimal number of screen lines to keep above and below the cursor.
opt.scrolloff = 8

opt.more = false

---- (unused) TJ settings ----
-- opt.shada = { "'10", '<0', 's10', 'h' }

-- opt.swapfile = false

-- I don't understand the utility
-- Don't have `o` add a comment
opt.formatoptions:remove 'o'

-- Diagnostics. Since Neovim 0.11 the message text is hidden by default (only signs and
-- underlines); show it at the end of the line again.
vim.diagnostic.config {
  severity_sort = true, -- errors win over warnings in the sign column and inline
  virtual_text = { spacing = 2, source = 'if_many', prefix = '●' }, -- name the source when several report
  float = { source = 'if_many' }, -- <leader>e (border comes from 'winborder')
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = ' ',
      [vim.diagnostic.severity.WARN] = ' ',
      [vim.diagnostic.severity.INFO] = ' ',
      [vim.diagnostic.severity.HINT] = '󰌵 ',
    },
  },
}

-- Remote-plugin providers nothing in this config uses: skip probing for them at
-- startup (and the :checkhealth warnings about them).
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
