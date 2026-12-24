vim.pack.add({
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
})

require("blink.cmp").setup({
  keymap = { preset = "enter" }, -- Enter accepts, Ctrl+N and Ctrl+P move
  completion = {
    list = { selection = { preselect = true, auto_insert = false } }, -- first item is picked right away
    menu = {
      border = "rounded",
      draw = {
        treesitter = { "lsp" }, -- color names like code
        columns = {
          { "kind_icon" },
          { "label", "label_description", gap = 1 },
          { "kind", "source_name", gap = 1 },
        },
        components = { -- name plus parameters
          label = {
            text = function(ctx)
              return ctx.label .. ctx.label_detail .. require("config.signature")(ctx)
            end,
          },
        },
      },
    },
    documentation = { auto_show = true, auto_show_delay_ms = 0, window = { border = "rounded" } },
  },
  signature = { enabled = true, window = { border = "rounded" } }, -- show parameters while typing a call
})

-- Popup colors: same background as the editor
local colors = {
  Menu = "Normal",
  MenuBorder = "FloatBorder",
  Doc = "Normal",
  DocBorder = "FloatBorder",
  DocSeparator = "FloatBorder",
  SignatureHelp = "Normal",
  SignatureHelpBorder = "FloatBorder",
  Kind = "Type",
  Source = "Comment",
  LabelDescription = "Comment",
}
for part, group in pairs(colors) do
  vim.api.nvim_set_hl(0, "BlinkCmp" .. part, { link = group })
end
