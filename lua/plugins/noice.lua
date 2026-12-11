return{
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        enabled=true,

        dependencies = {
            "MunifTanjim/nui.nvim",
            "rcarriga/nvim-notify",
        },

        opts = {
            cmdline = {
                view = "cmdline_popup",
            },

            messages = {
                enabled = false,
            },
        },
    },
}
