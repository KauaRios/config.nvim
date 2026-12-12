vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "noir_red"

local set = vim.api.nvim_set_hl

local bg        = "#0a0a0c"
local bg_alt    = "#111115"
local bg_visual = "#3d1118"
local fg        = "#e4e4e7"
local muted     = "#62626e"
local red       = "#e63946"
local red_soft  = "#ff6b78"
local red_pale  = "#d9a7ad"
local border    = "#4a161e"

set(0, "Normal",         { fg = fg, bg = bg })
set(0, "NormalFloat",    { fg = fg, bg = bg_alt })
set(0, "FloatBorder",    { fg = red, bg = bg_alt })
set(0, "CursorLine",     { bg = bg_alt })
set(0, "Visual",         { bg = bg_visual })
set(0, "LineNr",         { fg = muted })
set(0, "CursorLineNr",   { fg = red, bold = true })
set(0, "SignColumn",     { bg = bg })
set(0, "EndOfBuffer",    { fg = "#1e1e24" })
set(0, "MatchParen",     { fg = red, bg = bg_visual, bold = true })
set(0, "Search",         { fg = bg, bg = red })
set(0, "IncSearch",      { fg = bg, bg = red_soft, bold = true })

set(0, "Comment",        { fg = muted, italic = true })
set(0, "Keyword",        { fg = red, bold = true })
set(0, "Statement",      { fg = red, bold = true })
set(0, "Conditional",    { fg = red, bold = true })
set(0, "Repeat",         { fg = red, bold = true })
set(0, "Include",        { fg = red_soft })
set(0, "PreProc",        { fg = red_soft })
set(0, "Type",           { fg = red_soft })
set(0, "Function",       { fg = "#ffffff", bold = true })
set(0, "String",         { fg = red_pale })
set(0, "Number",         { fg = red_soft })
set(0, "Boolean",        { fg = red })
set(0, "Constant",       { fg = red_soft })
set(0, "Identifier",     { fg = fg })
set(0, "Operator",       { fg = "#a1a1aa" })
set(0, "Delimiter",      { fg = "#8e8e98" })

set(0, "@keyword",               { link = "Keyword" })
set(0, "@keyword.return",        { fg = red, bold = true })
set(0, "@keyword.directive",     { link = "PreProc" })
set(0, "@type",                  { link = "Type" })
set(0, "@type.builtin",          { link = "Type" })
set(0, "@function",              { link = "Function" })
set(0, "@function.call",         { fg = "#f4f4f5" })
set(0, "@function.builtin",      { fg = red_soft })
set(0, "@string",                { link = "String" })
set(0, "@number",                { link = "Number" })
set(0, "@comment",               { link = "Comment" })
set(0, "@variable",              { fg = fg })
set(0, "@variable.parameter",    { fg = "#d4d4d8" })
set(0, "@punctuation.bracket",   { fg = "#9f9fa9" })
set(0, "@punctuation.delimiter", { fg = "#7a7a85" })

set(0, "StatusLine",      { fg = fg, bg = "#161013" })
set(0, "StatusLineNC",    { fg = muted, bg = bg })
set(0, "Pmenu",           { fg = fg, bg = bg_alt })
set(0, "PmenuSel",        { fg = "#ffffff", bg = bg_visual, bold = true })
set(0, "Directory",       { fg = red_soft, bold = true })
set(0, "DiagnosticError", { fg = "#ff2a3c" })
set(0, "DiagnosticWarn",  { fg = "#e5a93c" })
set(0, "DiagnosticInfo",  { fg = "#9ca3af" })
set(0, "DiagnosticHint",  { fg = "#71717a" })

set(0, "NeoTreeNormal",         { fg = fg, bg = bg })
set(0, "NeoTreeNormalNC",       { fg = fg, bg = bg })
set(0, "NeoTreeDirectoryIcon",  { fg = red })
set(0, "NeoTreeDirectoryName",  { fg = fg })
set(0, "TelescopeBorder",       { fg = border, bg = bg })
set(0, "TelescopeSelection",    { bg = bg_visual, bold = true })
set(0, "SnacksDashboardHeader", { fg = red })
set(0, "SnacksDashboardKey",    { fg = red, bold = true })
set(0, "SnacksDashboardIcon",   { fg = red_soft })
