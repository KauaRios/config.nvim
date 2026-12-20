return {
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      local actions = require("telescope.actions")
      require("telescope").setup({
        defaults = {
          mappings = {
            i = {
              ["<C-c>"] = function()
                vim.cmd("stopinsert")
              end,
            },
            n = {
              ["<C-c>"] = actions.close,
            },
          },
        },
      })
    end,
  },
}
