local M = {}

local query = vim.treesitter.query.parse('markdown', '(fenced_code_block) @block')
local min_width = 40

local function mark(row, col, conceal, opts)
  return { start_row = row, start_col = col, conceal = conceal, opts = opts }
end

local function icon_for(language)
  local icon, hl = require('nvim-web-devicons').get_icon_by_filetype(language)
  if not icon then
    icon, hl = require('nvim-web-devicons').get_icon(language, language)
  end
  return icon, hl
end

local function box(buf, node, marks)
  local top, col, last, last_col = node:range()
  if last_col == 0 then
    last = last - 1
  end

  local info, closed
  for child in node:iter_children() do
    if child:type() == 'info_string' then
      info = vim.trim(vim.treesitter.get_node_text(child, buf))
    elseif child:type() == 'fenced_code_block_delimiter' and child:range() > top then
      closed = true
    end
  end
  if last - top < 2 then
    return
  end

  local lines = vim.api.nvim_buf_get_lines(buf, top, last + 1, false)
  col = col + #lines[1]:sub(col + 1):match '^%s*'
  local indent = vim.fn.strdisplaywidth(lines[1]:sub(1, col))
  local bottom = closed and last or last + 1

  local label = {}
  if info and info ~= '' then
    local icon, hl = icon_for(info:match '^[%w_+-]+' or info)
    label = { { ' ' .. (icon and icon .. ' ' or '') .. info .. ' ', hl or 'RenderMarkdownCodeInfo' } }
  end
  local label_width = label[1] and vim.fn.strdisplaywidth(label[1][1]) or 0

  local widths = {}
  local inner = math.max(min_width, label_width + 2)
  for row = top + 1, bottom - 1 do
    local line = lines[row - top + 1] or ''
    widths[row] = vim.fn.strdisplaywidth(line:sub(col + 1), indent + 2) + 2
    inner = math.max(inner, widths[row])
  end
  local win = vim.fn.bufwinid(buf)
  if win ~= -1 then
    local available = vim.api.nvim_win_get_width(win) - vim.fn.getwininfo(win)[1].textoff - indent - 2
    inner = math.max(math.min(inner, available), label_width + 1)
  end

  local border = 'RenderMarkdownCodeBorder'
  local function edge(row, text)
    marks[#marks + 1] = mark(row, col, 'code_border', { end_col = #lines[row - top + 1], conceal = '' })
    marks[#marks + 1] = mark(row, col, 'code_border', { virt_text = text, virt_text_pos = 'overlay' })
  end

  local head = { { '╭─', border } }
  vim.list_extend(head, label)
  head[#head + 1] = { ('─'):rep(inner - label_width - 1) .. '╮', border }
  edge(top, head)

  for row = top + 1, bottom - 1 do
    local length = #(lines[row - top + 1] or '')
    marks[#marks + 1] = mark(row, math.min(col, length), false, {
      virt_text = { { (' '):rep(math.max(col - length, 0)) }, { '│ ', border } },
      virt_text_pos = 'inline',
      priority = 100,
    })
    if widths[row] <= inner then
      marks[#marks + 1] = mark(row, 0, false, {
        virt_text = { { '│', border } },
        virt_text_win_col = indent + inner + 1,
      })
    end
  end

  if closed then
    edge(last, { { '╰' .. ('─'):rep(inner) .. '╯', border } })
  end
end

function M.parse(ctx)
  local marks = {}
  for _, node in query:iter_captures(ctx.root, ctx.buf) do
    box(ctx.buf, node, marks)
  end
  return marks
end

return M
