-- =====================================================================
-- NEOVIM ENTRYPOINT
-- =====================================================================

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Core config
require("config.options")

-- Lazy bootstrap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

-- Plugins
require("lazy").setup({
  { import = "plugins.ui" },
  { import = "plugins.lsp" },
  { import = "plugins.cmp" },
  { import = "plugins.java" },
}, {
  rocks = {
    enabled = false,
    hererocks = false,
  },
})

-- Post-plugin configs
require("config.lsp")
require("config.keymaps")