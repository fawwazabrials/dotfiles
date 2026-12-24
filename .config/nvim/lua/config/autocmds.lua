vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Flash the text you just copied",
  callback = function()
    vim.hl.hl_op()
  end,
})
