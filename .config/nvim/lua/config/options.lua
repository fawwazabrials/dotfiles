vim.g.mapleader = " " -- Space starts your own shortcuts

vim.o.number = true -- show line numbers
-- vim.o.relativenumber = true   -- count from the cursor, so 5j is easy to aim

vim.o.expandtab = true -- Tab inserts spaces
vim.o.shiftwidth = 2 -- indent by 2
vim.o.tabstop = 2 -- show a tab as 2 wide

vim.o.ignorecase = true -- search ignores case
vim.o.smartcase = true -- unless you type a capital

vim.o.scrolloff = 8 -- keep 8 lines visible around the cursor
vim.o.signcolumn = "yes" -- left column for error and Git marks
vim.o.splitright = true -- new splits open right
vim.o.splitbelow = true -- and below
-- file name at the top right, and "recording @a" while recording a macro
vim.o.winbar = "%=%{reg_recording() == '' ? '' : 'recording @' .. reg_recording() .. '  '}%m %f"

vim.o.clipboard = "unnamedplus" -- share the system clipboard
vim.o.undofile = true -- keep undo history after closing

vim.opt.fillchars:append({ eob = " " }) -- no ~ after the end of the file
vim.o.cmdheight = 0 -- show the command line only while typing in it
