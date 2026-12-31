vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "cor_atual"

local set = vim.api.nvim_set_hl

local function parse_hex(hex)
  return tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
end

local function mix(a, b, t)
  local ar, ag, ab = parse_hex(a)
  local br, bg_c, bb = parse_hex(b)
  local r = math.floor(ar + (br - ar) * t + 0.5)
  local g = math.floor(ag + (bg_c - ag) * t + 0.5)
  local bl = math.floor(ab + (bb - ab) * t + 0.5)
  return string.format("#%02x%02x%02x", r, g, bl)
end

local function read_theme_accent(fallback)
  local state_home = os.getenv("XDG_STATE_HOME")
  if not state_home or state_home == "" then
    local home = os.getenv("HOME")
    if not home or home == "" then
      return fallback
    end
    state_home = home .. "/.local/state"
  end

  local path = state_home .. "/dotfiles-wallpaper/selection.json"
  local file = io.open(path, "r")
  if not file then
    return fallback
  end

  local content = file:read("*a")
  file:close()

  local ok, data = pcall(vim.json.decode, content)
  local primary = ok and type(data) == "table" and type(data.colors) == "table" and data.colors.primary or nil
  if type(primary) == "string" and primary:match("^#%x%x%x%x%x%x$") then
    return primary
  end
  return fallback
end

local bg          = "#0a0a0c"
local bg_alt      = "#111115"
local fg          = "#e4e4e7"
local muted       = "#848a9c"
local accent      = read_theme_accent("#e63946")
local accent_soft = mix(accent, "#ffffff", 0.28)
local accent_pale = mix(accent, fg, 0.62)
local bg_visual   = mix(bg, accent, 0.22)
local border      = mix(bg, accent, 0.28)
local status_bg   = mix(bg, accent, 0.08)

set(0, "Normal",         { fg = fg, bg = "NONE" })
set(0, "NormalNC",       { fg = fg, bg = "NONE" })
set(0, "NormalFloat",    { fg = fg, bg = bg_alt })
set(0, "FloatBorder",    { fg = accent, bg = bg_alt })
set(0, "CursorLine",     { bg = bg_alt })
set(0, "Visual",         { bg = bg_visual })
set(0, "LineNr",         { fg = muted, bg = "NONE" })
set(0, "CursorLineNr",   { fg = accent, bold = true })
set(0, "SignColumn",     { bg = "NONE" })
set(0, "EndOfBuffer",    { fg = "#2a2d3a", bg = "NONE" })
set(0, "MatchParen",     { fg = accent, bg = bg_visual, bold = true })
set(0, "Search",         { fg = bg, bg = accent })
set(0, "IncSearch",      { fg = bg, bg = accent_soft, bold = true })

set(0, "Comment",        { fg = muted, italic = true })
set(0, "Keyword",        { fg = accent, bold = true })
set(0, "Statement",      { fg = accent, bold = true })
set(0, "Conditional",    { fg = accent, bold = true })
set(0, "Repeat",         { fg = accent, bold = true })
set(0, "Include",        { fg = accent_soft })
set(0, "PreProc",        { fg = accent_soft })
set(0, "Type",           { fg = accent_soft })
set(0, "Function",       { fg = "#ffffff", bold = true })
set(0, "String",         { fg = accent_pale })
set(0, "Number",         { fg = accent_soft })
set(0, "Boolean",        { fg = accent })
set(0, "Constant",       { fg = accent_soft })
set(0, "Identifier",     { fg = fg })
set(0, "Operator",       { fg = "#a1a1aa" })
set(0, "Delimiter",      { fg = "#8e8e98" })

set(0, "@keyword",               { link = "Keyword" })
set(0, "@keyword.return",        { fg = accent, bold = true })
set(0, "@keyword.directive",     { link = "PreProc" })
set(0, "@type",                  { link = "Type" })
set(0, "@type.builtin",          { link = "Type" })
set(0, "@function",              { link = "Function" })
set(0, "@function.call",         { fg = "#f4f4f5" })
set(0, "@function.builtin",      { fg = accent_soft })
set(0, "@string",                { link = "String" })
set(0, "@number",                { link = "Number" })
set(0, "@comment",               { link = "Comment" })
set(0, "@variable",              { fg = fg })
set(0, "@variable.parameter",    { fg = "#d4d4d8" })
set(0, "@punctuation.bracket",   { fg = "#9f9fa9" })
set(0, "@punctuation.delimiter", { fg = "#7a7a85" })

set(0, "StatusLine",      { fg = fg, bg = status_bg })
set(0, "StatusLineNC",    { fg = muted, bg = bg })
set(0, "Pmenu",           { fg = fg, bg = bg_alt })
set(0, "PmenuSel",        { fg = "#ffffff", bg = bg_visual, bold = true })
set(0, "Directory",       { fg = accent_soft, bold = true })
set(0, "DiagnosticError", { fg = "#ff2a3c" })
set(0, "DiagnosticWarn",  { fg = "#e5a93c" })
set(0, "DiagnosticInfo",  { fg = "#9ca3af" })
set(0, "DiagnosticHint",  { fg = "#71717a" })

set(0, "NeoTreeNormal",         { fg = fg, bg = bg })
set(0, "NeoTreeNormalNC",       { fg = fg, bg = bg })
set(0, "NeoTreeDirectoryIcon",  { fg = accent })
set(0, "NeoTreeDirectoryName",  { fg = fg })
set(0, "TelescopeBorder",       { fg = border, bg = bg })
set(0, "TelescopeSelection",    { bg = bg_visual, bold = true })
set(0, "SnacksDashboardHeader", { fg = accent })
set(0, "SnacksDashboardKey",    { fg = accent, bold = true })
set(0, "SnacksDashboardIcon",   { fg = accent_soft })
