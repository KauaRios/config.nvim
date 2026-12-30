-- Tema autoral Slate (azul-ardósia dessaturado) em Lua puro (zero dependências).
-- Paleta fria e sóbria: destaque (#8aa6bf), apoio (#788694), fundo (#101216).
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end
vim.g.colors_name = "slate"

local set = vim.api.nvim_set_hl

local p = {
    bg         = "#101216",
    bg_alt     = "#16191f",
    bg_float   = "#13161b",
    bg_visual  = "#222b36",
    bg_status  = "#181c23",
    border     = "#29313d",
    fg         = "#dfe4ea",
    fg_bright  = "#edf1f5",
    fg_dim     = "#9aa5b1",
    muted      = "#5b6570",
    gutter     = "#464f5a",
    accent     = "#8aa6bf",
    slate      = "#788694",
    ice        = "#a6b2bd",
    sage       = "#8ca693",
    sand       = "#b8b094",
    red        = "#cf6a6a",
    warn       = "#c7ae78",
}

-- Interface base
set(0, "Normal",         { fg = p.fg, bg = p.bg })
set(0, "NormalFloat",    { fg = p.fg, bg = p.bg_float })
set(0, "FloatBorder",    { fg = p.accent, bg = p.bg_float })
set(0, "FloatTitle",     { fg = p.bg, bg = p.accent, bold = true })
set(0, "CursorLine",     { bg = p.bg_alt })
set(0, "CursorColumn",   { bg = p.bg_alt })
set(0, "ColorColumn",    { bg = p.bg_alt })
set(0, "Visual",         { bg = p.bg_visual })
set(0, "LineNr",         { fg = p.gutter })
set(0, "CursorLineNr",   { fg = p.accent, bold = true })
set(0, "SignColumn",     { bg = p.bg })
set(0, "EndOfBuffer",    { fg = "#1d222b" })
set(0, "VertSplit",      { fg = p.border })
set(0, "WinSeparator",   { fg = p.border })
set(0, "MatchParen",     { fg = p.fg_bright, bg = "#2d3a49", bold = true })
set(0, "Search",         { fg = p.bg, bg = p.accent })
set(0, "IncSearch",      { fg = p.bg, bg = p.fg_bright, bold = true })
set(0, "CurSearch",      { fg = p.bg, bg = p.fg_bright, bold = true })
set(0, "NonText",        { fg = "#262c36" })
set(0, "Whitespace",     { fg = "#262c36" })
set(0, "Title",          { fg = p.accent, bold = true })
set(0, "Directory",      { fg = p.accent, bold = true })

-- Sintaxe tradicional (fria, técnica e sóbria)
set(0, "Comment",        { fg = p.muted, italic = true })
set(0, "Keyword",        { fg = p.accent, bold = true })
set(0, "Statement",      { fg = p.accent, bold = true })
set(0, "Conditional",    { fg = p.accent, bold = true })
set(0, "Repeat",         { fg = p.accent, bold = true })
set(0, "Exception",      { fg = p.accent, bold = true })
set(0, "Include",        { fg = p.slate })
set(0, "PreProc",        { fg = p.slate })
set(0, "Define",         { fg = p.slate })
set(0, "Macro",          { fg = p.slate })
set(0, "Type",           { fg = p.ice })
set(0, "StorageClass",   { fg = p.accent, bold = true })
set(0, "Structure",      { fg = p.accent, bold = true })
set(0, "Typedef",        { fg = p.accent, bold = true })
set(0, "Function",       { fg = p.fg_bright, bold = true })
set(0, "String",         { fg = p.sage })
set(0, "Character",      { fg = p.sage })
set(0, "SpecialChar",    { fg = p.sand })
set(0, "Number",         { fg = p.sand })
set(0, "Float",          { fg = p.sand })
set(0, "Boolean",        { fg = p.sand, bold = true })
set(0, "Constant",       { fg = p.ice })
set(0, "Identifier",     { fg = p.fg })
set(0, "Operator",       { fg = p.fg_dim })
set(0, "Delimiter",      { fg = p.slate })
set(0, "Special",        { fg = p.sand })
set(0, "Error",          { fg = p.red, bold = true })
set(0, "Todo",           { fg = p.bg, bg = p.accent, bold = true })

-- Treesitter
set(0, "@comment",               { link = "Comment" })
set(0, "@keyword",               { link = "Keyword" })
set(0, "@keyword.return",        { fg = p.accent, bold = true })
set(0, "@keyword.conditional",   { fg = p.accent, bold = true })
set(0, "@keyword.repeat",        { fg = p.accent, bold = true })
set(0, "@keyword.import",        { fg = p.slate })
set(0, "@keyword.directive",     { fg = p.slate })
set(0, "@type",                  { fg = p.ice })
set(0, "@type.builtin",          { fg = p.ice })
set(0, "@function",              { fg = p.fg_bright, bold = true })
set(0, "@function.call",         { fg = p.fg_bright })
set(0, "@function.builtin",      { fg = p.accent })
set(0, "@function.method",       { fg = p.fg_bright, bold = true })
set(0, "@string",                { fg = p.sage })
set(0, "@string.escape",         { fg = p.sand })
set(0, "@number",                { fg = p.sand })
set(0, "@boolean",               { fg = p.sand, bold = true })
set(0, "@constant",              { fg = p.ice })
set(0, "@constant.builtin",      { fg = p.sand })
set(0, "@variable",              { fg = p.fg })
set(0, "@variable.parameter",    { fg = "#ced6df" })
set(0, "@variable.member",       { fg = p.fg })
set(0, "@property",              { fg = p.fg })
set(0, "@operator",              { fg = p.fg_dim })
set(0, "@punctuation.bracket",   { fg = p.fg_dim })
set(0, "@punctuation.delimiter", { fg = p.muted })
set(0, "@punctuation.special",   { fg = p.sand })

-- Statusline, Menus e Completion (blink.cmp)
set(0, "StatusLine",         { fg = p.fg, bg = p.bg_status })
set(0, "StatusLineNC",       { fg = p.muted, bg = p.bg })
set(0, "Pmenu",              { fg = p.fg, bg = p.bg_float })
set(0, "PmenuSel",           { fg = p.bg, bg = p.accent, bold = true })
set(0, "PmenuSbar",          { bg = p.bg_alt })
set(0, "PmenuThumb",         { bg = p.slate })
set(0, "BlinkCmpGhostText",  { fg = p.muted, italic = true })

-- Diagnósticos LSP e Trouble
set(0, "DiagnosticError",           { fg = p.red })
set(0, "DiagnosticWarn",            { fg = p.warn })
set(0, "DiagnosticInfo",            { fg = p.accent })
set(0, "DiagnosticHint",            { fg = p.slate })
set(0, "DiagnosticUnderlineError",  { undercurl = true, sp = p.red })
set(0, "DiagnosticUnderlineWarn",   { undercurl = true, sp = p.warn })
set(0, "DiagnosticUnderlineInfo",   { undercurl = true, sp = p.accent })
set(0, "DiagnosticUnderlineHint",   { undercurl = true, sp = p.slate })

-- Telescope, Oil, Flash, Snacks e Noice
set(0, "TelescopeNormal",        { fg = p.fg, bg = p.bg_float })
set(0, "TelescopeBorder",        { fg = p.border, bg = p.bg_float })
set(0, "TelescopePromptBorder",  { fg = p.accent, bg = p.bg_float })
set(0, "TelescopePromptTitle",   { fg = p.bg, bg = p.accent, bold = true })
set(0, "TelescopeSelection",     { fg = p.fg_bright, bg = p.bg_visual, bold = true })
set(0, "TelescopeMatching",      { fg = p.accent, bold = true })

set(0, "FlashBackdrop",          { fg = p.muted })
set(0, "FlashMatch",             { fg = p.fg, bg = p.bg_visual })
set(0, "FlashCurrent",           { fg = p.bg, bg = p.ice, bold = true })
set(0, "FlashLabel",             { fg = p.bg, bg = p.accent, bold = true })

set(0, "SnacksDashboardHeader",  { fg = p.accent })
set(0, "SnacksDashboardKey",     { fg = p.accent, bold = true })
set(0, "SnacksDashboardIcon",    { fg = p.slate })
set(0, "SnacksDashboardDesc",    { fg = p.fg })
set(0, "SnacksDashboardFooter",  { fg = p.muted, italic = true })
set(0, "SnacksIndent",           { fg = "#1e232c" })
set(0, "SnacksIndentScope",      { fg = p.slate })

set(0, "NoiceCmdlinePopupBorder", { fg = p.accent, bg = p.bg_float })
set(0, "NoiceCmdlineIcon",        { fg = p.accent })
set(0, "OilDir",                  { fg = p.accent, bold = true })
set(0, "OilDirIcon",              { fg = p.slate })

-- Diff / Git
set(0, "DiffAdd",    { fg = p.sage, bg = "#17221d" })
set(0, "DiffChange", { fg = p.accent, bg = "#19222d" })
set(0, "DiffDelete", { fg = p.red, bg = "#25181b" })
set(0, "DiffText",   { fg = p.bg, bg = p.accent, bold = true })
