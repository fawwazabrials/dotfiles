vim.pack.add({
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-flutter/flutter-tools.nvim",
})

-- Starts the Dart language server (dartls) itself, so don't enable dartls in lsp.lua
require("flutter-tools").setup({
  lsp = { capabilities = require("blink.cmp").get_lsp_capabilities() },
})
