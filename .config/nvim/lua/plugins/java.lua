return {

  -- ================================================================
  -- JAVA LSP
  -- ================================================================

  {
    "mfussenegger/nvim-jdtls",
    ft = "java",
  },

  -- ================================================================
  -- SPRING BOOT
  -- ================================================================

  -- {
  --   "Java-Spring-Boot/Java-Spring-Boot.nvim",

  --   ft = "java",

  --   dependencies = {
  --     "neovim/nvim-lspconfig",
  --   },

  --   config = function()
  --     require("java-spring-boot").setup({})
  --   end,
  -- },

  -- ================================================================
  -- DAP
  -- ================================================================

  {
    "mfussenegger/nvim-dap",

    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },

    config = function()

      local dap = require("dap")
      local dapui = require("dapui")

      dapui.setup()

      dap.listeners.before.attach.dapui_config = function()
        dapui.open()
      end

      dap.listeners.before.launch.dapui_config = function()
        dapui.open()
      end

      dap.listeners.before.event_terminated.dapui_config = function()
        dapui.close()
      end

      dap.listeners.before.event_exited.dapui_config = function()
        dapui.close()
      end

      vim.keymap.set("n", "<F9>", dap.toggle_breakpoint)
      vim.keymap.set("n", "<F10>", dap.step_over)
      vim.keymap.set("n", "<F11>", dap.step_into)
      vim.keymap.set("n", "<F12>", dap.continue)

    end,
  },

}