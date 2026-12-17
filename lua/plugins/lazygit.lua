return {
    "folke/snacks.nvim",
    opts = {
        lazygit = {
            configure = true,
        },
    },
    keys = {
        {
            "<leader>l",
            function()
                Snacks.lazygit()
            end,
            desc = "Abrir Lazygit",
        },
    },
}

