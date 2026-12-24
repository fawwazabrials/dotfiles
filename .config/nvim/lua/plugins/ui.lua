vim.pack.add({ "https://github.com/folke/which-key.nvim" })

-- Shows the possible next keys when you pause after Space
require("which-key").setup({ preset = "modern" })
require("which-key").add({ { "<leader>g", group = "Git" } })

-- Status line at the bottom, open files at the top
require("mini.statusline").setup()
require("mini.tabline").setup()

-- Alt+1 to Alt+9 jump to an open file
for i = 1, 9 do
  vim.keymap.set("n", "<A-" .. i .. ">", function()
    local buf = vim.fn.getbufinfo({ buflisted = 1 })[i]
    if buf then
      vim.api.nvim_set_current_buf(buf.bufnr)
    end
  end, { desc = "Go to open file " .. i })
end
