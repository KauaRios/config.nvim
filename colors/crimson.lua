vim.cmd("highlight clear")
    vim.g.colors_name = "crimson"
  
    local set = vim.api.nvim_set_hl
  
    set(0, "Normal",        { fg = "#f2e9e9", bg = "#12090b" }) -- ou bg = "NONE" para transparente
    set(0, "CursorLine",    { bg = "#1f0f13" })
    set(0, "Visual",        { bg = "#4a1520" })
    set(0, "LineNr",        { fg = "#6e4248" })
    set(0, "CursorLineNr",  { fg = "#ff4d6d", bold = true })
    set(0, "SignColumn",    { bg = "NONE" })
  
    set(0, "Comment",       { fg = "#7a5459", italic = true })
    set(0, "Keyword",       { fg = "#ff3b5c", bold = true })
    set(0, "Function",      { fg = "#ff758f" })
    set(0, "String",        { fg = "#ffb3c1" }) 
    set(0, "Number",        { fg = "#ff8fa3" })
    set(0, "Type",          { fg = "#ff4d6d" })
    set(0, "Operator",      { fg = "#e63946" })
  
    -- Links para o Treesitter (C, Rust, Lua, etc.)
    set(0, "@keyword",      { link = "Keyword" })
    set(0, "@function",     { link = "Function" }) 
    set(0, "@string",       { link = "String" }) 
    set(0, "@number",       { link = "Number" })
    set(0, "@type",         { link = "Type" })
    set(0, "@comment",      { link = "Comment" })
  
    -- Barra e diagnósticos (LSP / Lualine)
    set(0, "StatusLine",      { fg = "#f2e9e9", bg = "#2b0d14" })
    set(0, "DiagnosticError", { fg = "#ff2a4b" })
    set(0, "DiagnosticWarn",  { fg = "#ff9f1c" }) 
