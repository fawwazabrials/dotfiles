vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
})

-- Teach the Lua server about Neovim, for editing this config
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
    },
  },
})

-- Mason downloads these servers and turns them on
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = {
    "tsc",           -- TypeScript, JavaScript
    "html", "cssls", "tailwindcss",
    "pyright",       -- Python: types and completion
    "ruff",          -- Python: linting and formatting
    "gopls",         -- Go
    "clangd",        -- C, C++
    "rust_analyzer", -- Rust
    "jdtls",         -- Java
    "lua_ls", "bashls", "jsonls", "yamlls",
    "tombi",         -- TOML
    "dockerls", "marksman",
  },
})

-- Show error messages at the end of the line
vim.diagnostic.config({ virtual_text = true })

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show the full error" })
