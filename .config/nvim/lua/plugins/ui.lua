return {

  -- ================================================================
  -- TOKYONIGHT
  -- ================================================================

  {
    "folke/tokyonight.nvim",
    priority = 1000,
    lazy = false,

    config = function()
      require("tokyonight").setup({
        style = "night",
        transparent = true,

        styles = {
          sidebars = "transparent",
          floats = "transparent",
        },

        on_colors = function(colors)
          colors.blue = "#00E2C7"
          colors.cyan = "#00F0FF"
          colors.green = "#00FF99"
          colors.border = "#00E2C7"
        end,

        on_highlights = function(hl)
          hl.FloatBorder = { fg = "#00E2C7", bg = "NONE" }
          hl.TelescopeBorder = { fg = "#00E2C7", bg = "NONE" }
          hl.TelescopeTitle = { fg = "#00FF99", bold = true }
        end,
      })

      vim.cmd.colorscheme("tokyonight")
    end,
  },

  -- ================================================================
  -- SNACKS
  -- ================================================================

  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,

    opts = {
      bigfile = { enabled = true },

      dashboard = {
        enabled = true,

        preset = {
          header = [[
██╗  ██╗██╗   ██╗██████╗ ██████╗
██║  ██║╚██╗ ██╔╝██╔══██╗██╔══██╗
███████║ ╚████╔╝ ██████╔╝██████╔╝
██╔══██║  ╚██╔╝  ██╔═══╝ ██╔══██╗
██║  ██║   ██║   ██║     ██║  ██║
╚═╝  ╚═╝   ╚═╝   ╚═╝     ╚═╝  ╚═╝
          ]],
        },
      },

      notifier = {
        enabled = true,
        timeout = 3000,
      },

      picker = {
        enabled = true,
        ui_select = true,
      },

      indent = { enabled = true },
      scope = { enabled = true },
      statuscolumn = { enabled = true },
    },
  },

  -- ================================================================
  -- NOICE
  -- ================================================================

  {
    "folke/noice.nvim",
    event = "VeryLazy",

    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },

    opts = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true,
        },
      },

      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
        lsp_doc_border = true,
      },
    },
  },

  -- ================================================================
  -- LUALINE
  -- ================================================================

  {
    "nvim-lualine/lualine.nvim",

    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },

    config = function()
      require("lualine").setup({
        options = {
          theme = "tokyonight",
          globalstatus = true,
        },
      })
    end,
  },

  -- ================================================================
  -- TELESCOPE
  -- ================================================================

  {
    "nvim-telescope/telescope.nvim",

    tag = "0.1.8",

    dependencies = {
      "nvim-lua/plenary.nvim",
    },

    config = function()
      require("telescope").setup({
        defaults = {
          winblend = 10,

          layout_config = {
            prompt_position = "top",
          },

          sorting_strategy = "ascending",
        },
      })
    end,
  },

}