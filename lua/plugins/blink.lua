return {
    "saghen/blink.cmp",

    -- Versão estável, sem acompanhar a v2 experimental
    version = "1.10.2",

    opts = {
        -- Tab aceita as sugestões
        keymap = {
            preset = "default",
            ["<Tab>"] = {
                "select_and_accept",
                "fallback",
            },
        },

        -- Autocomplete estilo Fish
        completion = {
            accept = {
                auto_brackets = {
                    enabled = true,
                },
            },
            menu = {
                auto_show = false,
            },
            ghost_text = {
                enabled = true,
                show_without_selection = true,
            },
        },

        -- Fontes de sugestões
        sources = {
            default = { "lsp", "path", "buffer" },
        },

        -- Implementação Lua, sem baixar o binário Rust
        fuzzy = {
            implementation = "lua",
        },
    },

    config = function(_, opts)
        require("blink.cmp").setup(opts)

        vim.api.nvim_set_hl(0, "BlinkCmpGhostText", {
            fg = "#777777",
            italic = true,
        })
    end,
}

