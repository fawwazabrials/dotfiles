vim.pack.add({
  "https://github.com/nvim-mini/mini.nvim",
  "https://github.com/ibhagwan/fzf-lua",
})

-- File type icons, used by both tools below
require("mini.icons").setup()

-- File browser
local files = require("mini.files")
files.setup({
  windows = { preview = true, width_focus = 30, width_preview = 60 },
  options = { permanent_delete = false }, -- deleted files go to a trash folder
})
require("config.files_git") -- show which files changed in Git

vim.keymap.set("n", "<leader>f", function()
  local path = vim.api.nvim_buf_get_name(0)
  files.open(vim.uv.fs_stat(path) and path or nil)
end, { desc = "Browse files next to this one" })
vim.keymap.set("n", "<leader>F", function()
  files.open()
end, { desc = "Browse files from the project folder" })

-- Search
local fzf = require("fzf-lua")
fzf.setup({
  grep = {
    -- Also search hidden files such as .config, but not .git
    rg_opts = "--hidden --glob=!.git --column --line-number --no-heading --color=always --smart-case --max-columns=4096 -e",
  },
})

vim.keymap.set("n", "<leader><leader>", fzf.files, { desc = "Find file by name" })
vim.keymap.set("n", "<leader>/", fzf.live_grep, { desc = "Search text in all files" })
vim.keymap.set("n", "<leader>,", fzf.buffers, { desc = "Switch between open files" })
vim.keymap.set("n", "<leader>r", fzf.resume, { desc = "Reopen the last search" })
vim.keymap.set("n", "<leader>h", fzf.helptags, { desc = "Search the help" })
vim.keymap.set("n", "<leader>k", fzf.keymaps, { desc = "Search shortcuts" })
