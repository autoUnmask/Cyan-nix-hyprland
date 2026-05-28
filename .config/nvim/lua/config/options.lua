-- =====================================================================
-- OPTIONS
-- =====================================================================

local opt = vim.opt

opt.termguicolors = true

opt.number = true
opt.relativenumber = true

opt.mouse = "a"
opt.clipboard = "unnamedplus"

opt.cursorline = true
opt.signcolumn = "yes"

opt.splitbelow = true
opt.splitright = true

opt.scrolloff = 8
opt.sidescrolloff = 8

opt.updatetime = 250
opt.timeoutlen = 400

opt.cmdheight = 1
opt.showmode = false

opt.pumblend = 10
opt.winblend = 10

-- Transparency
vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE" })