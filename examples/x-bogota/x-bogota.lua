-- Ghostty X Bogota, with additional shades for editor surfaces.
vim.o.background = 'dark'
vim.cmd('highlight clear')
vim.g.colors_name = 'x-bogota'
local bg, fg, pink, green, yellow, cyan, coral = '#200b0a', '#f7f1ff', '#fc618d', '#7bd88f', '#ffed89', '#47e6ff', '#ff9999'
local panel, line, muted = '#301514', '#431e20', '#bd9897'
local function paint(names, f, b, style)
  for name in names:gmatch('%S+') do
    local opts = { fg = f, bg = b }
    if style then opts[style] = true end
    vim.api.nvim_set_hl(0, name, opts)
  end
end
paint('Normal NormalNC SignColumn NvimTreeNormal',fg,bg)
paint('NormalFloat Pmenu StatusLineNC TabLine TabLineFill',fg,panel)
paint('FloatBorder WinSeparator LineNr NonText Whitespace', '#956c6b')
paint('CursorLine CursorColumn ColorColumn',nil,line)
paint('CursorLineNr',yellow,line,'bold')
paint('Visual Cursor',bg,fg)
paint('Search',bg,yellow,'bold')
paint('StatusLine',fg,panel)
paint('PmenuSel TabLineSel',bg,'#d88789','bold')
paint('IncSearch',bg,pink)
paint('Comment',muted,nil,'italic')
paint('Statement Keyword Conditional Repeat Operator Exception DiagnosticError ErrorMsg Removed GitSignsDelete',pink)
paint('Function Directory Title Special DiagnosticInfo Changed GitSignsChange',cyan)
paint('String Character Added DiagnosticOk GitSignsAdd',green)
paint('Type StorageClass Structure PreProc DiagnosticWarn WarningMsg',yellow)
paint('Constant Boolean Number Float Identifier DiagnosticHint',coral)
paint('Delimiter @variable',fg)
paint('MatchParen Todo',bg,cyan,'bold')
paint('DiffAdd',green,'#173521')
paint('DiffDelete',pink,'#481421')
paint('DiffChange',cyan,'#163239')
paint('DiffText',bg,cyan)
for i, color in ipairs({bg,pink,green,yellow,cyan,coral,cyan,fg,'#525053',pink,green,yellow,cyan,coral,cyan,fg}) do
  vim.g['terminal_color_' .. (i-1)] = color
end
