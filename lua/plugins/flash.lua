return {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {
        modes = {
            search = { enabled = true },
            char = { enabled = false },
        },
    },
    config = function(_, opts)
        require("flash").setup(opts)

        local function set_flash_hl()
            vim.api.nvim_set_hl(0, "FlashLabel", { fg = "#000000", bg = "#facc15", bold = true })
            vim.api.nvim_set_hl(0, "FlashMatch", { fg = "#e5e7eb", bg = "#374151", bold = true })
            vim.api.nvim_set_hl(0, "FlashCurrent", { fg = "#ffffff", bg = "#2563eb", bold = true })
            vim.api.nvim_set_hl(0, "FlashBackdrop", { fg = "#6b7280" })
        end

        set_flash_hl()
        vim.api.nvim_create_autocmd("ColorScheme", {
            group = vim.api.nvim_create_augroup("UserFlashHighlights", { clear = true }),
            callback = set_flash_hl,
        })
    end,
    keys = {
        {
            "s",
            mode = { "n", "x", "o" },
            function()
                require("flash").jump()
            end,
            desc = "Flash (pular na tela)",
        },
        {
            "S",
            mode = { "n", "x", "o" },
            function()
                require("flash").treesitter()
            end,
            desc = "Flash Treesitter (selecionar bloco)",
        },
        {
            "r",
            mode = "o",
            function()
                require("flash").remote()
            end,
            desc = "Flash remoto (operar à distância)",
        },
        {
            "<c-s>",
            mode = { "c" },
            function()
                require("flash").toggle()
            end,
            desc = "Alternar labels do Flash na busca",
        },
    },
}
