return {
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        view_options = {
            show_hidden = true,
        },
        keymaps = {
            ["<leader>f"] = {
                callback = function()
                    local dir = require("oil").get_current_dir()
                    if dir then
                        require("telescope.builtin").find_files({ cwd = dir })
                    end
                end,
                mode = "n",
                desc = "Buscar arquivos nesta pasta (Telescope)",
            },
            ["<leader>g"] = {
                callback = function()
                    local dir = require("oil").get_current_dir()
                    if dir then
                        require("telescope.builtin").live_grep({ cwd = dir })
                    end
                end,
                mode = "n",
                desc = "Buscar texto nesta pasta (Telescope)",
            },
        },
    },
    keys = {
        { "-", "<cmd>Oil<cr>", desc = "Abrir pasta pai (Oil)" },
        { "<leader>e", "<cmd>Oil<cr>", desc = "Abrir explorador de arquivos (Oil)" },
    },
}
