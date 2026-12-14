require("config.lazy")
require("config.lsp")


vim.opt.relativenumber=true
-- Abre ou fecha a árvore lateral.
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Alternar explorador de arquivos" })


-- telescope configuration
local builtin=require('telescope.builtin')
vim.keymap.set('n', '<leader>f',builtin.find_files,{desc="Busca Arquivos"})

vim.keymap.set("i", "<C-c>", "<Esc>", {
    desc = "Voltar ao modo normal",
    silent = true,
})


--configs de terminal no nvim
vim.keymap.set("n", "<leader>t", function() vim.cmd("botright 12split | terminal") end, { desc = "Abrir terminal embaixo", })
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Sair do modo terminal" })

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

vim.keymap.set("x", "<A-j>", ":m '>+1<CR>gv=gv", {
    desc = "Mover linhas para baixo",
    silent = true,
})

vim.keymap.set("x", "<A-k>", ":m '<-2<CR>gv=gv", {
    desc = "Mover linhas para cima",
    silent = true,
})




vim.keymap.set('n','<leader>g',builtin.live_grep,{desc="Busca texto"})
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- identação
-- Indentação padrão
vim.opt.expandtab = true 
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.autoindent = true
vim.opt.softtabstop = 4
-- Indentação automática
vim.opt.smartindent = true

-- colorscheme
vim.cmd.colorscheme("cor_atual")
vim.api.nvim_create_autocmd("FileType",
{ pattern = "*",
callback = function() vim.opt_local.formatoptions:remove({ "c",
    "r",
    "o" }) end,
})


-- comando para ativar Guias de identaçao
vim.api.nvim_create_user_command("Indent", function()
    if Snacks.indent.enabled then
        Snacks.indent.disable()    
    else                         
        Snacks.indent.enable()  
    end
end, { desc = "Ligar/desligar guias de indentação" })

--comando para salvar rapido caso eu Digite errado
vim.api.nvim_create_user_command("W",  "w<bang>",  { bang = true })
vim.api.nvim_create_user_command("Wa", "wa<bang>", { bang = true })
vim.api.nvim_create_user_command("WA", "wa<bang>", { bang = true })



