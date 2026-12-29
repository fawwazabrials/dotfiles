-- After nvim-treesitter updates, update its parsers too
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      vim.cmd("TSUpdate")
    end
  end,
})

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

-- Languages to download parsers for (skips the ones already installed)
require("nvim-treesitter").install({
  "javascript",
  "typescript",
  "tsx",
  "html",
  "css",
  "python",
  "go",
  "gomod",
  "cpp",
  "rust",
  "java",
  "dart",
  "bash",
  "zsh",
  "json",
  "yaml",
  "toml",
  "dockerfile",
  "sql",
})

-- Turn on highlighting for every file type that has a parser
vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
