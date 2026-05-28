-- =====================================================================
-- LSP CONFIG
-- =====================================================================

local capabilities =
  require("cmp_nvim_lsp").default_capabilities()

local lspconfig = require("lspconfig")

-- ================================================================
-- LUA
-- ================================================================

lspconfig.lua_ls.setup({
  capabilities = capabilities,
})

-- ================================================================
-- PYTHON
-- ================================================================

lspconfig.pyright.setup({
  capabilities = capabilities,
})

-- ================================================================
-- JAVA
-- ================================================================

lspconfig.jdtls.setup({
  capabilities = capabilities,

  flags = {
    debounce_text_changes = 150,
  },
})

-- ================================================================
-- FLOATING WINDOWS
-- ================================================================

vim.diagnostic.config({
  float = {
    border = "rounded",
  },
})

-- ================================================================
-- FLOATING WINDOWS
-- ================================================================

vim.diagnostic.config({
  float = {
    border = "rounded",
  },
})

require("lspconfig.ui.windows").default_options.border = "rounded"