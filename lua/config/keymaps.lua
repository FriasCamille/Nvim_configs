local builtin = require("telescope.builtin")
local api = require('remote-sshfs.api')
local map = vim.api.nvim_set_keymap
local opts = { noremap = true, silent = true }
local pick = require("nvim-ros2.pickers")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files"})
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help tags" })
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>ef", ":NvimTreeFocus<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>en", ":NvimTreeFindFile<CR>", { noremap = true, silent = true })
vim.keymap.set('n', '<leader>rc', api.connect, {})
vim.keymap.set('n', '<leader>rd', api.disconnect, {})
vim.keymap.set('n', '<leader>re', api.edit, {})

-- Move to previous/next
vim.keymap.set('n', '<leader>,', '<Cmd>BufferPrevious<CR>', opts)
vim.keymap.set('n', '<leader>.', '<Cmd>BufferNext<CR>', opts)

-- Re-order to previous/next
vim.keymap.set('n', '<leader><', '<Cmd>BufferMovePrevious<CR>', opts)
vim.keymap.set('n', '<leader>>', '<Cmd>BufferMoveNext<CR>', opts)

-- Goto buffer in position...
vim.keymap.set('n', '<leader>1', '<Cmd>BufferGoto 1<CR>', opts)
vim.keymap.set('n', '<leader>2', '<Cmd>BufferGoto 2<CR>', opts)
vim.keymap.set('n', '<leader>3', '<Cmd>BufferGoto 3<CR>', opts)
vim.keymap.set('n', '<leader>4', '<Cmd>BufferGoto 4<CR>', opts)
vim.keymap.set('n', '<leader>5', '<Cmd>BufferGoto 5<CR>', opts)
vim.keymap.set('n', '<leader>6', '<Cmd>BufferGoto 6<CR>', opts)
vim.keymap.set('n', '<leader>7', '<Cmd>BufferGoto 7<CR>', opts)
vim.keymap.set('n', '<leader>8', '<Cmd>BufferGoto 8<CR>', opts)
vim.keymap.set('n', '<leader>9', '<Cmd>BufferGoto 9<CR>', opts)
vim.keymap.set('n', '<leader>0', '<Cmd>BufferLast<CR>', opts)

-- Pin/unpin buffer
vim.keymap.set('n', '<leader>p', '<Cmd>BufferPin<CR>', opts)
-- Pin/unpin buffer
vim.keymap.set('n', '<leader>c', '<Cmd>BufferClose<CR>', opts)


--gitsigns
vim.keymap.set("n", "<leader>gp", ":Gitsigns preview_hunk<CR>", {})
vim.keymap.set("n", "<leader>gb", ":Gitsigns toggle_current_line_blame<CR>", {})

--nvim-ros2

vim.keymap.set("n", "<leader>li", pick.interfaces,{})
vim.keymap.set("n", "<leader>ln", pick.nodes,{})
vim.keymap.set("n", "<leader>la", pick.actions,{})
vim.keymap.set("n", "<leader>lt", pick.topics_info,{})
vim.keymap.set("n", "<leader>le", pick.topics_echo,{})
vim.keymap.set("n", "<leader>ls", pick.services,{})

-- Lspsaga

vim.keymap.set('n', '<leader>h', '<cmd>Lspsaga hover_doc<CR>')
vim.keymap.set('n', '<leader>gd', '<cmd>Lspsaga goto_definition<CR>')
vim.keymap.set('n', '<leader>gh', '<cmd>Lspsaga lsp_finder<CR>')
vim.keymap.set('n', '<leader>gr', '<cmd>Lspsaga rename<CR>')
vim.keymap.set('n', '<leader>ga', '<cmd>Lspsaga code_action<CR>')
vim.keymap.set('n', '<leader>[e', '<cmd>Lspsaga diagnostic_jump_prev<CR>')
vim.keymap.set('n', '<leader>]e', '<cmd>Lspsaga diagnostic_jump_next<CR>')

--general

vim.keymap.set("n", "<Tab>", ">gv", { noremap = true, silent = true })
vim.keymap.set("n", "<S-Tab>", "<gv", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>ve", ":lua vim.diagnostic.open_float()<CR>", { noremap = true, silent = true })
