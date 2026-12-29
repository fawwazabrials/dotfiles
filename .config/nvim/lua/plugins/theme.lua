vim.pack.add({ "https://github.com/ficcdaf/ashen.nvim" })

vim.cmd.colorscheme("ashen")

-- The theme also flashes copied text, but with an outdated function that shows a warning.
-- autocmds.lua already does it, so remove the theme's version.
pcall(vim.api.nvim_del_augroup_by_name, "ashen_highlight_yank")
