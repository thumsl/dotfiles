vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.keymap.set("n", "<leader>pv", vim.cmd.NvimTreeToggle)
vim.keymap.set("n", "<leader>dt", ":DapUiToggle<CR>")
vim.keymap.set("n", "<leader>db", ":DapBreakpoint<CR>")
vim.keymap.set("n", "<leader>dc", ":DapContinue<CR>")

vim.keymap.set('n', '<leader>dt', function() require('dapui').toggle() end, { desc = 'Toggle DAP UI' })
vim.keymap.set('n', '<leader>dr', function() require('dap').continue() end, { desc = 'Continue execution' })
vim.keymap.set('n', '<leader>db', function() require('dap').toggle_breakpoint() end, { desc = 'Toggle breakpoint' })
vim.keymap.set('n', '<leader>gf', ":tab split<CR>", { desc = 'Open file in new tab' })
vim.keymap.set('n', '<leader>ds', function() require('dap').step_over() end, { desc = 'Step over' })
vim.keymap.set('n', '<leader>di' , function() require('dap').step_into() end, { desc = 'Step into' })
vim.keymap.set('n', '<leader>do' , function() require('dap').step_out() end, { desc = 'Step out' })

vim.keymap.set('n', '<leader>dc', function() require('dap').clear_breakpoints() end, { desc = 'Clear breakpoints' })

vim.opt.termguicolors = true
