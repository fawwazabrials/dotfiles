vim.pack.add({
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
})

-- Formatters (and shellcheck, for Bash errors) installed by Mason
require("mason-tool-installer").setup({
  ensure_installed = { "prettier", "stylua", "shfmt", "goimports", "shellcheck" },
})

local prettier = { "prettier" }
require("conform").setup({
  formatters_by_ft = {
    javascript = prettier,
    javascriptreact = prettier,
    typescript = prettier,
    typescriptreact = prettier,
    html = prettier,
    css = prettier,
    json = prettier,
    jsonc = prettier,
    yaml = prettier,
    markdown = prettier,
    python = { "ruff_organize_imports", "ruff_format" },
    go = { "goimports" },
    lua = { "stylua" },
    sh = { "shfmt" },
    bash = { "shfmt" },
  },
  -- Everything else (C, C++, Rust, TOML) is formatted by its language server
  default_format_opts = { lsp_format = "fallback" },
  format_on_save = function()
    if vim.g.format_on_save then
      return { timeout_ms = 2000 }
    end
  end,
})

vim.g.format_on_save = true
vim.keymap.set({ "n", "x" }, "<leader>cf", function()
  require("conform").format()
end, { desc = "Format file or selection" })
vim.keymap.set("n", "<leader>cF", function()
  vim.g.format_on_save = not vim.g.format_on_save
  vim.notify("Format on save: " .. (vim.g.format_on_save and "on" or "off"))
end, { desc = "Turn format on save on or off" })
