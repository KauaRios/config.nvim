require("config.lazy")
    require("config.lsp")


    vim.opt.number=true
    -- Abre ou fecha a árvore lateral.
    vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Alternar explorador de arquivos" })


    -- telescope configuration
    local builtin=require('telescope.builtin')
    vim.keymap.set('n', '<leader>f',builtin.find_files,{desc="Busca Arquivos"})



    vim.keymap.set("i", "<C-c>", "<Esc>", {
        desc = "Voltar ao modo normal",
        silent = true,
    })


    vim.keymap.set("n", "<leader>t", function() vim.cmd("botright 12split | terminal") end, { desc = "Abrir terminal embaixo", })

    vim.keymap.set("n", "<C-d>", "<C-d>zz")
    vim.keymap.set("n", "<C-u>", "<C-u>zz")

    vim.keymap.set("v", "j", ":m '>+1<cr>gv=gv")
    vim.keymap.set("v", "k", ":m '<-2<cr>gv=gv")
     



vim.keymap.set('n','<leader>g',builtin.live_grep,{desc="Busca texto"})
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])


-- identação
-- Indentação padrão
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4



-- Indentação automática
vim.opt.autoindent = true
vim.opt.smartindent = true

