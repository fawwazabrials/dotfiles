vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Flash the text you just copied",
  callback = function()
    vim.hl.hl_op()
  end,
})

vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
  desc = 'Update "recording @a" at the top of every split',
  callback = function()
    vim.schedule(function()
      vim.cmd("redrawstatus!")
    end)
  end,
})
