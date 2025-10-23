-- Molten (Jupyter notebook support) keymaps
local opts = { noremap = true, silent = true }

-- Initialize Molten in a buffer
vim.keymap.set("n", "<leader>mi", ":MoltenInit<CR>", opts)

-- Evaluate
vim.keymap.set("n", "<leader>me", ":MoltenEvaluateOperator<CR>", opts)
vim.keymap.set("n", "<leader>ml", ":MoltenEvaluateLine<CR>", opts)
vim.keymap.set("v", "<leader>me", ":<C-u>MoltenEvaluateVisual<CR>gv", opts)
vim.keymap.set("n", "<leader>mr", ":MoltenReevaluateCell<CR>", opts)

-- Show/hide output
vim.keymap.set("n", "<leader>mo", ":MoltenShowOutput<CR>", opts)
vim.keymap.set("n", "<leader>mh", ":MoltenHideOutput<CR>", opts)

-- Delete cell
vim.keymap.set("n", "<leader>md", ":MoltenDelete<CR>", opts)

-- Interrupt/restart kernel
vim.keymap.set("n", "<leader>mx", ":MoltenInterrupt<CR>", opts)

-- Auto-commands for Python files
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function()
    -- Automatically initialize molten for Python files if desired
    -- vim.cmd("MoltenInit python3")
  end,
})
