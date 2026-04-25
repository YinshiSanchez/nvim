-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

if vim.g.vscode then
  vim.keymap.del("n", "<leader>l")

  -- Navigate between panel
  map("n", "<leader>j", "<cmd>call VSCodeNotify('workbench.action.navigateDown')<cr>")
  map("n", "<leader>k", "<cmd>call VSCodeNotify('workbench.action.navigateUp')<cr>")
  map("n", "<leader>h", "<cmd>call VSCodeNotify('workbench.action.navigateLeft')<cr>")
  map("n", "<leader>l", "<cmd>call VSCodeNotify('workbench.action.navigateRight')<cr>")

  -- Split editor
  map("n", "<leader>-", "<cmd>call VSCodeNotify('workbench.action.splitEditorDown')<cr>")
  map("n", "<leader>|", "<cmd>call VSCodeNotify('workbench.action.splitEditorRight')<cr>")

  -- Show explorer view
  map("n", "<leader>e", "<cmd>call VSCodeNotify('workbench.view.explorer')<cr>")
end
