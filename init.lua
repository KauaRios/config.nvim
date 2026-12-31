require("config.lazy")
require("config.lsp")

vim.opt.relativenumber = true
vim.opt.clipboard = "unnamedplus"

-- Telescope (carregado sob demanda ao apertar o atalho)
vim.keymap.set("n", "<leader>f", function()
    require("telescope.builtin").find_files()
end, { desc = "Busca Arquivos" })

vim.keymap.set("n", "<leader>g", function()
    require("telescope.builtin").live_grep()
end, { desc = "Busca texto" })

vim.keymap.set("i", "<C-c>", "<Esc>", {
    desc = "Voltar ao modo normal",
    silent= true,
})

-- Configs de terminal no nvim
vim.keymap.set("n", "<leader>t", function()
    vim.cmd("botright 12split | terminal")
end, { desc = "Abrir terminal embaixo" })
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Sair do modo terminal" })

vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-d>", "<C-d>zz")

-- Navegação rápida para início e fim da linha
vim.keymap.set({ "n", "x", "o" }, "H", "^", { desc = "Ir para o início da linha" })
vim.keymap.set({ "n", "x", "o" }, "L", "$", { desc = "Ir para o fim da linha" })


vim.keymap.set("x", "<A-j>", ":m '>+1<CR>gv=gv", {
    desc = "Mover linhas para baixo",
    silent = true,
})

vim.keymap.set("x", "<A-k>", ":m '<-2<CR>gv=gv", {
    desc = "Mover linhas para cima",
    silent = true,
})

-- Manter seleção visual ao indentar
vim.keymap.set("x", "<", "<gv", { desc = "Indentar para a esquerda mantendo seleção" })
vim.keymap.set("x", ">", ">gv", { desc = "Indentar para a direita mantendo seleção" })

vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- Indentação padrão
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.autoindent = true
vim.opt.smartindent = true

-- Colorscheme (sincronizado automaticamente com o tema ativo do Ghostty)
vim.cmd.colorscheme("noir_sync")

-- Fundo transparente para mostrar o wallpaper do terminal (preserva fg do tema e fundo dos popups)
local function set_transparent_bg()
    for _, group in ipairs({ "Normal", "NormalNC", "SignColumn", "LineNr", "EndOfBuffer" }) do
        local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
        hl.bg = nil
        hl.ctermbg = nil
        vim.api.nvim_set_hl(0, group, hl)
    end
end
set_transparent_bg()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_transparent_bg })




vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        vim.opt_local.formatoptions:remove({ "c", "r", "o" })
    end,
})

-- Comando para ativar guias de indentação
vim.api.nvim_create_user_command("Indent", function()
    if Snacks.indent.enabled then
        Snacks.indent.disable()
    else
        Snacks.indent.enable()
    end
end, { desc = "Ligar/desligar guias de indentação" })



-- Comandos para salvar rápido caso digite errado
vim.api.nvim_create_user_command("W", "w<bang>", { bang = true })
vim.api.nvim_create_user_command("Wa", "wa<bang>", { bang = true })
vim.api.nvim_create_user_command("WA", "wa<bang>", { bang = true })







