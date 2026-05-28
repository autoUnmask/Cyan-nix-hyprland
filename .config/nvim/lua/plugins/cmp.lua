return {

  -- ================================================================
  -- AUTOPAIRS
  -- ================================================================

  {
    "windwp/nvim-autopairs",

    event = "InsertEnter",

    config = function()
      require("nvim-autopairs").setup()
    end,
  },

  -- ================================================================
  -- AUTOCOMPLETE
  -- ================================================================

  {
    "hrsh7th/nvim-cmp",

    event = "InsertEnter",

    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "L3MON4D3/LuaSnip",
      "rafamadriz/friendly-snippets",
    },

    config = function()
      local cmp = require("cmp")

      require("luasnip.loaders.from_vscode").lazy_load()

      cmp.setup({

        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end,
        },

        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },

        mapping = cmp.mapping.preset.insert({

          ["<C-Space>"] = cmp.mapping.complete(),

          ["<CR>"] = cmp.mapping.confirm({
            select = true,
          }),

          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            else
              fallback()
            end
          end, { "i", "s" }),

          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            else
              fallback()
            end
          end, { "i", "s" }),

        }),

        sources = {
          { name = "nvim_lsp" },
          { name = "luasnip" },
        },

      })

      local cmp_autopairs =
        require("nvim-autopairs.completion.cmp")

      cmp.event:on(
        "confirm_done",
        cmp_autopairs.on_confirm_done()
      )
    end,
  },

}