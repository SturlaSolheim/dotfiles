vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.g.mapleader = " "

vim.opt.swapfile = false
vim.wo.relativenumber = true
vim.opt_local.conceallevel = 2

vim.opt.wrap = false
vim.opt.cursorline = true

vim.api.nvim_create_autocmd("InsertLeave", { command = "silent! wall" })

vim.keymap.set('n', '<leader>ed', '<cmd>Telescope diagnostics<cr>', { desc = 'Workspace diagnostics' })

vim.opt.autochdir = true
-- Navigate vim panes better
vim.keymap.set('n', '<c-k>', ':wincmd k<CR>')
vim.keymap.set('n', '<c-j>', ':wincmd j<CR>')
vim.keymap.set('n', '<c-h>', ':wincmd h<CR>')
vim.keymap.set('n', '<c-l>', ':wincmd l<CR>')

vim.keymap.set('n', '<M-h>', '<C-o>', { desc = 'Navigate back' })
vim.keymap.set('n', '<M-l>', '<C-i>', { desc = 'Navigate forward' })

vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>')
vim.wo.number = true

