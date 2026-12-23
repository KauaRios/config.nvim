-- Configuração baseada na documentação oficial do Harpoon v2 (ThePrimeagen/harpoon)
return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
        local harpoon = require("harpoon")

        -- REQUIRED
        harpoon:setup()

        vim.keymap.set("n", "<leader>a", function()
            harpoon:list():add()
        end, { desc = "Harpoon: adicionar arquivo" })

        vim.keymap.set("n", "<leader>h", function()
            harpoon.ui:toggle_quick_menu(harpoon:list())
        end, { desc = "Harpoon: alternar menu" })

        vim.keymap.set("n", "<leader>1", function()
            harpoon:list():select(1)
        end, { desc = "Harpoon: ir para arquivo 1" })

        vim.keymap.set("n", "<leader>2", function()
            harpoon:list():select(2)
        end, { desc = "Harpoon: ir para arquivo 2" })

        vim.keymap.set("n", "<leader>3", function()
            harpoon:list():select(3)
        end, { desc = "Harpoon: ir para arquivo 3" })

        vim.keymap.set("n", "<leader>4", function()
            harpoon:list():select(4)
        end, { desc = "Harpoon: ir para arquivo 4" })

        vim.keymap.set("n", "<leader>5", function()
            harpoon:list():select(5)
        end, { desc = "Harpoon: ir para arquivo 5" })

        vim.keymap.set("n", "<leader>6", function()
            harpoon:list():select(6)
        end, { desc = "Harpoon: ir para arquivo 6" })

        vim.keymap.set("n", "<leader>p", function()
            harpoon:list():prev()
        end, { desc = "Harpoon: arquivo anterior" })

        vim.keymap.set("n", "<leader>n", function()
            harpoon:list():next()
        end, { desc = "Harpoon: próximo arquivo" })
    end,
}
