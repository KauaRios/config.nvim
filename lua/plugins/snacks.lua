local function load_header(path)
    local ok, lines = pcall(vim.fn.readfile, path)
    if not ok or #lines == 0 then
        return ""
    end
    local max_width = 0
    for _, line in ipairs(lines) do
        max_width = math.max(max_width, vim.api.nvim_strwidth(line))
    end
    for i, line in ipairs(lines) do
        local pad = max_width - vim.api.nvim_strwidth(line)
        if pad > 0 then
            lines[i] = line .. string.rep(" ", pad)
        end
    end
    return table.concat(lines, "\n")
end

return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        dashboard = {
            enabled = true,
            width = 64,
            preset = {
                header = load_header(vim.fn.stdpath("config") .. "/lua/plugins/christmas_header.txt"),
                keys = {
                    { icon = " ", key = "n", desc = "Novo Arquivo", action = ":ene | startinsert" },
                    { icon = " ", key = "r", desc = "Arquivos Recentes", action = ":browse oldfiles" },
                    { icon = " ", key = "c", desc = "Configuração", action = ":e $MYVIMRC" },
                    { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
                    { icon = " ", key = "q", desc = "Sair", action = ":qa" },
                },
            },
            sections = {
                { section = "header" },
                { section = "keys", gap = 1, padding = 1 },
                { section = "recent_files", title = "Recentes", limit = 5, padding = 1 },
                { section = "startup" },
            },
        },
    },
}
