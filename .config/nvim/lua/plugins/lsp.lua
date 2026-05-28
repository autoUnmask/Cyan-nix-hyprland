return {

  -- ================================================================
  -- TREESITTER
  -- ================================================================

  {
    "nvim-treesitter/nvim-treesitter",

    build = ":TSUpdate",

    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "lua",
          "vim",
          "vimdoc",
          "bash",
          "c",
          "cpp",
          "java",
          "python",
          "javascript",
          "typescript",
          "json",
        },

        highlight = {
          enable = true,
        },

        indent = {
          enable = true,
        },
      })
    end,
  },

  -- ================================================================
  -- MASON
  -- ================================================================

  {
    "williamboman/mason.nvim",

    config = function()
      require("mason").setup()
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",

    dependencies = {
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
    },

    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",
          "pyright",
          "jdtls",
        },
      })
    end,
  },

  -- ================================================================
  -- LSPCONFIG
  -- ================================================================

  {
    "neovim/nvim-lspconfig",
  },

}