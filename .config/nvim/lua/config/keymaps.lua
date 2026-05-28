-- =====================================================================
-- KEYMAPS
-- =====================================================================

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find Files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live Grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help Tags" })

-- ================================================================
-- JAVA RUNNER
-- ================================================================
local function run_java()
  vim.cmd("write")

  local file = vim.fn.expand("%:t")
  local dir = vim.fn.expand("%:p:h")

  vim.cmd("botright 12split")
  vim.cmd("terminal")

  local cmd = string.format(
    "cd '%s' && java '%s'",
    dir,
    file
  )

  vim.fn.chansend(vim.b.terminal_job_id, cmd .. "\n")

  vim.cmd("startinsert")
end


vim.keymap.set("n", "<F5>", function()
  if vim.bo.filetype == "java" then
    run_java()
  else
    print("Not a Java file")
  end
end, {
  desc = "Run Java Program",
  silent = true,
})