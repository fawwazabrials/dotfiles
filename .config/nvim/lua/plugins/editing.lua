vim.pack.add({ "https://github.com/chrisgrieser/nvim-spider" })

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
