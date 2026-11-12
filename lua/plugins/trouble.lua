return {
    "folke/trouble.nvim",
    cmd = "Trouble",

    opts = {},

    keys = {
        {
            "<leader>xx",
            "<cmd>Trouble diagnostics toggle<cr>",
            desc = "Mostrar erros",
        },
        {
            "<leader>cs",
            "<cmd>Trouble symbols toggle focus=false<cr>",
            desc = "Mostrar classes e funções",
        },
        {
            "<leader>cl",
            "<cmd>Trouble lsp toggle focus=false<cr>",
            desc = "Referências e definições",
        },
    },
}
