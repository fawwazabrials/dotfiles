vim.pack.add({
  "https://github.com/chrisgrieser/nvim-spider",
  "https://github.com/folke/flash.nvim",
})

-- s, two letters, then the label: jump there
require("flash").setup({ modes = { char = { enabled = false } } }) -- leave f, t and ; alone
vim.keymap.set({ "n", "x", "o" }, "s", function()
  require("flash").jump()
end, { desc = "Jump to text on screen" })

-- w, e and b also stop inside camelCase and snake_case
for _, key in ipairs({ "w", "e", "b" }) do
  vim.keymap.set({ "n", "o", "x" }, key, function()
    require("spider").motion(key)
  end, { desc = "Spider " .. key })
end

-- Close brackets and quotes automatically
require("mini.pairs").setup()

-- Add, delete and replace surrounding characters
require("mini.surround").setup({
  mappings = {
    add = ";;",
    delete = ";d",
    replace = ";r",
    find = ";f",
    find_left = ";F",
    highlight = ";h",
  },
})
