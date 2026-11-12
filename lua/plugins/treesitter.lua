return {
{
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
   build = ':TSUpdate',

   config = function()
      require("nvim-treesitter").install({
        "c",
        "cpp",
        "python",    
        "lua",
      })

      -- Ativar o Tree-sitter automaticamente
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "c", "cpp", "python", "lua" },
        callback = function(args)
          vim.treesitter.start(args.buf)
        end,
      })
    end,
  },
}

 

