return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",

    config = function()
      -- Linguagens instaladas neste computador; TSX é TypeScript com JSX.
      require("nvim-treesitter").install({
        "c",
        "cpp",
        "python",
        "lua",
        "rust",
        "javascript",
        "typescript",
        "tsx",
      })

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
        pattern = {
          "c", "cpp", "python", "lua", "rust",
          "javascript", "javascriptreact", "typescript", "typescriptreact",
        },
        callback = function(args)
          -- O download é assíncrono: na primeira instalação o parser pode não existir ainda.
          -- Após o download, reabra o arquivo para ativar o destaque.
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
}
