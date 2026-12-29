-- Remember the open files of each folder.
-- "nvim" brings them back, "nvim file" opens only that file.
local sessions = require("mini.sessions")
sessions.setup({ autowrite = false, file = "" })

local use_session = vim.fn.argc() == 0
local name = vim.fn.getcwd():gsub("/", "%%")

vim.api.nvim_create_autocmd("StdinReadPre", {
  callback = function()
    use_session = false -- text piped in, as in: git log | nvim -
  end,
})

vim.api.nvim_create_autocmd("VimEnter", {
  nested = true, -- so the reopened files get colors and language servers
  callback = function()
    if use_session and sessions.detected[name] then
      sessions.read(name, { verbose = false })
    end
  end,
})

vim.api.nvim_create_autocmd("VimLeavePre", {
  callback = function()
    local files = vim.tbl_filter(function(buf)
      return buf.name ~= "" and vim.bo[buf.bufnr].buftype == ""
    end, vim.fn.getbufinfo({ buflisted = 1 }))
    if use_session and #files > 0 then
      sessions.write(name, { force = true, verbose = false })
    end
  end,
})
