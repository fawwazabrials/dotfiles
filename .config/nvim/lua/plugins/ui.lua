vim.pack.add({ "https://github.com/folke/which-key.nvim" })

-- Shows the possible next keys when you pause after Space
require("which-key").setup({ preset = "modern" })
require("which-key").add({
  { "<leader>g", group = "Git" },
  { "<leader>b", group = "Buffer" },
  { "<leader>q", group = "Quit" },
})

-- Status line at the bottom, open files at the top
require("mini.statusline").setup()
local tabline = require("mini.tabline")
tabline.setup({
  -- Put a dot after files with unsaved changes
  format = function(buf_id, label)
    local dot = vim.bo[buf_id].modified and "● " or ""
    return tabline.default_format(buf_id, label) .. dot
  end,
})

-- Make the current file stand out in the top bar
for _, group in ipairs({ "MiniTablineCurrent", "MiniTablineModifiedCurrent" }) do
  vim.api.nvim_set_hl(0, group, { fg = "#121212", bg = "#D87C4A", bold = true })
end

-- Show messages in the bottom right corner instead of a "Press ENTER" prompt
-- Experimental in Neovim, so delete this line if an update breaks it
require("vim._core.ui2").enable({ msg = { targets = "msg" } })

-- Alt+1 to Alt+9 jump to an open file
for i = 1, 9 do
  vim.keymap.set({ "n", "i" }, "<A-" .. i .. ">", function()
    local buf = vim.fn.getbufinfo({ buflisted = 1 })[i]
    if buf then
      vim.api.nvim_set_current_buf(buf.bufnr)
    end
  end, { desc = "Go to open file " .. i })
end

-- Move between open files and close them, same keys as LazyVim
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous file" })
vim.keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next file" })
vim.keymap.set("n", "<leader>bd", function()
  require("mini.bufremove").delete()
end, { desc = "Close file, keep the split" })

-- Show Markdown with styled headings, tables and checkboxes
vim.pack.add({ "https://github.com/MeanderingProgrammer/render-markdown.nvim" })
require("render-markdown").setup({
  latex = { enabled = false }, -- math needs extra tools
  overrides = { buftype = { nofile = { enabled = false } } }, -- not in popups
})

-- Line showing the block the cursor is in
require("mini.indentscope").setup()

-- Cursor leaves a trail when it jumps
vim.pack.add({ "https://github.com/sphamba/smear-cursor.nvim" })
require("smear_cursor").setup()
