-- colors.lua
--
-- Color scheme: catppuccin frappé (kitty and zellij use frappé too).

return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    lazy = false,
    priority = 1000,
    init = function()
      -- catppuccin finds installed plugins (for its integrations) through lazy.nvim and
      -- also through vim.pack.get(). This config doesn't use vim.pack, and that call creates
      -- an empty ~/.local/share/nvim/site/pack/core, which lazy.nvim and vim.pack then warn
      -- about in :checkhealth. Hide vim.pack from it while the colorscheme loads.
      local pack_get = vim.pack.get
      vim.pack.get = function()
        return {}
      end
      require('catppuccin').setup {
        lsp_styles = {
          underlines = {
            errors = { 'undercurl' },
            hints = { 'undercurl' },
            warnings = { 'undercurl' },
            information = { 'undercurl' },
            ok = { 'undercurl' },
          },
        },
        term_colors = true,
        color_overrides = {
          frappe = {
            rosewater = '#f5e0dc',
            flamingo = '#f2cdcd',
            pink = '#f5c2e7',
            mauve = '#cba6f7',
            red = '#f38ba8',
            maroon = '#eba0ac',
            peach = '#fab387',
            yellow = '#f9e2af',
            green = '#a6e3a1',
            teal = '#94e2d5',
            sky = '#89dceb',
            sapphire = '#74c7ec',
            blue = '#89b4fa',
            lavender = '#b4befe',
          },
        },
        custom_highlights = function(c)
          return {
            NormalFloat = { fg = c.text, bg = c.base },
            FloatBorder = { fg = c.lavender, bg = c.base },
            FloatTitle = { fg = c.pink, bg = c.base },
            Pmenu = { fg = c.subtext0, bg = c.base },
            PmenuBorder = { fg = c.lavender, bg = c.base },
            PmenuKind = { fg = c.lavender, bg = c.base },
            WinSeparator = { fg = c.surface2 },
            Folded = { fg = c.lavender, bg = c.mantle },
            Visual = { bg = c.surface1, style = {} },
            VisualNOS = { bg = c.surface1, style = {} },
            CurSearch = { fg = c.base, bg = c.flamingo },
            NoiceCmdlinePopupBorder = { fg = c.pink },
            NoiceCmdlinePopupBorderSearch = { fg = c.yellow },
            CursorLineNr = { fg = c.pink },
            DiagnosticVirtualTextError = { fg = c.red, bg = c.none },
            DiagnosticVirtualTextWarn = { fg = c.yellow, bg = c.none },
            DiagnosticVirtualTextInfo = { fg = c.sky, bg = c.none },
            DiagnosticVirtualTextHint = { fg = c.teal, bg = c.none },
            CmpDocBorder = { fg = c.pink, bg = c.base },
            SnacksIndentChunk = { fg = c.mauve },
            SnacksPickerInputBorder = { fg = c.pink, bg = c.base },
            SnacksPickerListBorder = { fg = c.lavender, bg = c.base },
            SnacksPickerPreviewBorder = { fg = c.teal, bg = c.base },
            SnacksPickerInputTitle = { fg = c.pink, bg = c.base },
            SnacksPickerPreviewTitle = { fg = c.teal, bg = c.base },
            SnacksPickerToggle = { fg = c.mauve, bg = c.base },
            SnacksDashboardDesc = { fg = c.text },
            SnacksDashboardIcon = { fg = c.pink },
            SnacksDashboardKey = { fg = c.mauve },
            SnacksDashboardTitle = { fg = c.lavender },
            DashboardPink = { fg = c.pink },
            DashboardMauve = { fg = c.mauve },
            DashboardLavender = { fg = c.lavender },
            DashboardSky = { fg = c.sky },
            DashboardGreen = { fg = c.green },
            DashboardPeach = { fg = c.peach },
            RenderMarkdownCodeBorder = { fg = c.lavender },
            WhichKeyDesc = { fg = c.text },
            WhichKeyGroup = { fg = c.lavender },
          }
        end,
        integrations = {
          snacks = { enabled = true, indent_scope_color = 'surface2' },
          lualine = {
            -- Middle of the statusline on the editor background (default: mantle, which only
            -- matched when the explorer was open), so the mode/position bubbles stand out.
            all = function(c)
              return {
                normal = {
                  a = { bg = c.lavender, fg = c.base, gui = 'bold' },
                  b = { bg = c.surface0, fg = c.lavender },
                  c = { bg = c.base },
                },
                inactive = { a = { bg = c.base }, b = { bg = c.base }, c = { bg = c.base } },
              }
            end,
          },
        },
      }
      vim.cmd.colorscheme 'catppuccin-frappe'
      vim.pack.get = pack_get
    end,
  },
}
