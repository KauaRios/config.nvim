-- noir_sync.lua — Tema dark de alto contraste para fundo transparente,
-- sincronizado automaticamente com o tema ativo do Ghostty (~/.config/ghostty/config).

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end
vim.g.colors_name = "noir_sync"

local set = vim.api.nvim_set_hl

local function parse_hex(hex)
    return tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
end

local function mix(a, b, t)
    local ar, ag, ab = parse_hex(a)
    local br, bg, bb = parse_hex(b)
    local r = math.floor(ar + (br - ar) * t + 0.5)
    local g = math.floor(ag + (bg - ag) * t + 0.5)
    local bl = math.floor(ab + (bb - ab) * t + 0.5)
    return string.format("#%02x%02x%02x", r, g, bl)
end

local function expand_home(path)
    local home = os.getenv("HOME") or ""
    if path:sub(1, 2) == "~/" then
        return home .. path:sub(2)
    end
    return path
end

local function read_key_from_file(path, key)
    local file = io.open(path, "r")
    if not file then
        return nil
    end
    local value = nil
    for line in file:lines() do
        local trimmed = line:match("^%s*(.-)%s*$")
        if trimmed ~= "" and trimmed:sub(1, 1) ~= "#" then
            local k, v = trimmed:match("^([%w%-_]+)%s*=%s*(.+)$")
            if k == key and v then
                -- Remove eventual comentário inline e espaços extras
                v = v:gsub("%s+#.*$", ""):match("^%s*(.-)%s*$")
                if v ~= "" then
                    value = v
                end
            end
        end
    end
    file:close()
    return value
end

local function read_ghostty_accent(fallback)
    local config_home = os.getenv("XDG_CONFIG_HOME")
    if not config_home or config_home == "" then
        config_home = (os.getenv("HOME") or "") .. "/.config"
    end
    local main_cfg = config_home .. "/ghostty/config"

    -- 1. Procura o `config-file` ativo (ex.: theme_purple.conf / theme_red.conf)
    local nested = read_key_from_file(main_cfg, "config-file")
    if nested then
        nested = nested:gsub("^%?", "")
        local theme_path = expand_home(nested)
        local c = read_key_from_file(theme_path, "cursor-color")
        if c and c:match("^#%x%x%x%x%x%x$") then
            return c
        end
    end

    -- 2. Fallback: tenta ler `cursor-color` direto do config principal
    local direct = read_key_from_file(main_cfg, "cursor-color")
    if direct and direct:match("^#%x%x%x%x%x%x$") then
        return direct
    end

    return fallback
end

-- Paleta base de alto contraste (calibrada para fundo transparente sobre wallpapers escuros)
local bg_popup    = "#0b0c10"
local bg_surface  = "#14161f"
local fg          = "#eef0f6"
local fg_dim      = "#c8ccd8"
local muted       = "#98a0b5"
local subtle      = "#383d50"

local raw_accent  = read_ghostty_accent("#99d6ea")
local accent      = mix(raw_accent, "#ffffff", 0.22) -- vibrante e sempre legível sobre wallpaper
local accent_soft = mix(raw_accent, "#ffffff", 0.45)
local bg_visual   = mix(bg_popup, raw_accent, 0.28)
local bg_status   = mix(bg_popup, raw_accent, 0.12)
local border      = mix(bg_popup, accent, 0.55)

-- Cores semânticas claras (alta legibilidade em qualquer tema do Ghostty)
local col_func    = "#ffffff"
local col_type    = "#99d6ea" -- azul-gelo claro
local col_string  = "#a8ddb5" -- menta claro suave
local col_number  = "#f5c28b" -- âmbar claro
local col_op      = "#b8c0d4"

-- --- Interface Base (editor transparente, popups sólidos) ---
set(0, "Normal",          { fg = fg, bg = "NONE" })
set(0, "NormalNC",        { fg = fg, bg = "NONE" })
set(0, "NormalFloat",     { fg = fg, bg = bg_popup })
set(0, "FloatBorder",     { fg = border, bg = bg_popup })
set(0, "FloatTitle",      { fg = accent, bg = bg_popup, bold = true })
set(0, "CursorLine",      { bg = bg_surface })
set(0, "Visual",          { bg = bg_visual })
set(0, "LineNr",          { fg = muted, bg = "NONE" })
set(0, "CursorLineNr",    { fg = accent, bg = "NONE", bold = true })
set(0, "SignColumn",      { bg = "NONE" })
set(0, "EndOfBuffer",     { fg = subtle, bg = "NONE" })
set(0, "NonText",         { fg = subtle })
set(0, "WinSeparator",    { fg = subtle, bg = "NONE" })
set(0, "VertSplit",       { fg = subtle, bg = "NONE" })
set(0, "MatchParen",      { fg = "#ffffff", bg = bg_visual, bold = true })
set(0, "Search",          { fg = bg_popup, bg = accent_soft, bold = true })
set(0, "IncSearch",       { fg = bg_popup, bg = accent, bold = true })
set(0, "CurSearch",       { fg = bg_popup, bg = accent, bold = true })
set(0, "Directory",       { fg = col_type, bold = true })
set(0, "Title",           { fg = accent, bold = true })

set(0, "StatusLine",      { fg = fg, bg = bg_status })
set(0, "StatusLineNC",    { fg = muted, bg = bg_popup })
set(0, "Pmenu",           { fg = fg, bg = bg_popup })
set(0, "PmenuSel",        { fg = "#ffffff", bg = bg_visual, bold = true })
set(0, "PmenuThumb",      { bg = border })

-- --- Sintaxe clássica ---
set(0, "Comment",         { fg = muted, italic = true })
set(0, "Keyword",         { fg = accent, bold = true })
set(0, "Statement",       { fg = accent, bold = true })
set(0, "Conditional",     { fg = accent, bold = true })
set(0, "Repeat",          { fg = accent, bold = true })
set(0, "Exception",       { fg = accent, bold = true })
set(0, "Include",         { fg = accent_soft })
set(0, "PreProc",         { fg = accent_soft })
set(0, "Type",            { fg = col_type })
set(0, "StorageClass",    { fg = accent })
set(0, "Structure",       { fg = col_type })
set(0, "Function",        { fg = col_func, bold = true })
set(0, "String",          { fg = col_string })
set(0, "Character",       { fg = col_string })
set(0, "Number",          { fg = col_number })
set(0, "Float",           { fg = col_number })
set(0, "Boolean",         { fg = col_number, bold = true })
set(0, "Constant",        { fg = col_number })
set(0, "Identifier",      { fg = fg })
set(0, "Operator",        { fg = col_op })
set(0, "Delimiter",       { fg = fg_dim })
set(0, "Special",         { fg = accent_soft })

-- --- Treesitter ---
set(0, "@comment",               { link = "Comment" })
set(0, "@keyword",               { link = "Keyword" })
set(0, "@keyword.return",        { fg = accent, bold = true })
set(0, "@keyword.function",      { fg = accent, bold = true })
set(0, "@keyword.directive",     { fg = accent_soft })
set(0, "@type",                  { fg = col_type })
set(0, "@type.builtin",          { fg = col_type, italic = true })
set(0, "@function",              { fg = col_func, bold = true })
set(0, "@function.call",         { fg = "#f4f6fc" })
set(0, "@function.method",       { fg = col_func, bold = true })
set(0, "@function.builtin",      { fg = accent_soft })
set(0, "@string",                { fg = col_string })
set(0, "@string.escape",         { fg = col_number })
set(0, "@number",                { fg = col_number })
set(0, "@boolean",               { fg = col_number, bold = true })
set(0, "@constant",              { fg = col_number })
set(0, "@constant.builtin",      { fg = col_number, bold = true })
set(0, "@variable",              { fg = fg })
set(0, "@variable.parameter",    { fg = fg_dim, italic = true })
set(0, "@variable.member",       { fg = "#dde2f0" })
set(0, "@property",              { fg = "#dde2f0" })
set(0, "@operator",              { fg = col_op })
set(0, "@punctuation.bracket",   { fg = fg_dim })
set(0, "@punctuation.delimiter", { fg = muted })

-- --- LSP / Diagnósticos & Trouble ---
set(0, "DiagnosticError",          { fg = "#ff5c70" })
set(0, "DiagnosticWarn",           { fg = "#f5c26b" })
set(0, "DiagnosticInfo",           { fg = "#8ecae6" })
set(0, "DiagnosticHint",           { fg = "#a3b1cc" })
set(0, "DiagnosticUnderlineError", { sp = "#ff5c70", undercurl = true })
set(0, "DiagnosticUnderlineWarn",  { sp = "#f5c26b", undercurl = true })
set(0, "DiagnosticUnderlineInfo",  { sp = "#8ecae6", undercurl = true })
set(0, "DiagnosticUnderlineHint",  { sp = "#a3b1cc", undercurl = true })

-- --- Telescope ---
set(0, "TelescopeNormal",        { fg = fg, bg = bg_popup })
set(0, "TelescopeBorder",        { fg = border, bg = bg_popup })
set(0, "TelescopePromptNormal",  { fg = fg, bg = bg_surface })
set(0, "TelescopePromptBorder",  { fg = accent, bg = bg_surface })
set(0, "TelescopePromptTitle",   { fg = bg_popup, bg = accent, bold = true })
set(0, "TelescopeSelection",     { fg = "#ffffff", bg = bg_visual, bold = true })
set(0, "TelescopeMatching",      { fg = accent_soft, bold = true })

-- --- blink.cmp ---
set(0, "BlinkCmpMenu",           { fg = fg, bg = bg_popup })
set(0, "BlinkCmpMenuBorder",     { fg = border, bg = bg_popup })
set(0, "BlinkCmpMenuSelection",  { fg = "#ffffff", bg = bg_visual, bold = true })
set(0, "BlinkCmpGhostText",      { fg = muted, italic = true })
set(0, "BlinkCmpLabelMatch",     { fg = accent_soft, bold = true })

-- --- Flash.nvim ---
set(0, "FlashLabel",             { fg = bg_popup, bg = "#ffdd33", bold = true })
set(0, "FlashMatch",             { fg = "#ffffff", bg = bg_visual })
set(0, "FlashCurrent",           { fg = bg_popup, bg = accent, bold = true })

-- --- Snacks.nvim (Dashboard + Indent) ---
set(0, "SnacksDashboardHeader",  { fg = accent, bold = true })
set(0, "SnacksDashboardKey",     { fg = accent_soft, bold = true })
set(0, "SnacksDashboardIcon",    { fg = col_type })
set(0, "SnacksDashboardDesc",    { fg = fg })
set(0, "SnacksIndent",           { fg = subtle })
set(0, "SnacksIndentScope",      { fg = border })

-- --- Noice.nvim ---
set(0, "NoiceCmdlinePopup",       { fg = fg, bg = bg_popup })
set(0, "NoiceCmdlinePopupBorder", { fg = accent, bg = bg_popup })
set(0, "NoiceCmdlineIcon",        { fg = accent })
