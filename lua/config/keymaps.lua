-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<leader>mi", "<cmd>MoltenInit<CR>", {
  silent = true,
  desc = "Molten: initialize",
})

vim.keymap.set("n", "<leader>e", "<cmd>MoltenEvaluateOperator<CR>", {
  silent = true,
  desc = "Molten: run operator selection",
})

vim.keymap.set("n", "<leader>rl", "<cmd>MoltenEvaluateLine<CR>", {
  silent = true,
  desc = "Molten: evaluate line",
})

vim.keymap.set("n", "<leader>rr", "<cmd>MoltenReevaluateCell<CR>", {
  silent = true,
  desc = "Molten: re-evaluate cell",
})

vim.keymap.set("v", "<leader>r", ":<C-u>MoltenEvaluateVisual<CR>gv", {
  silent = true,
  desc = "Molten: evaluate visual selection",
})

vim.keymap.set("n", "<leader>rd", ":MoltenDelete<CR>", { silent = true, desc = "Molten: delete cell" })
vim.keymap.set("n", "<leader>oh", ":MoltenHideOutput<CR>", { silent = true, desc = "Molten: hide output" })
vim.keymap.set(
  "n",
  "<leader>os",
  ":noautocmd MoltenEnterOutput<CR>",
  { silent = true, desc = "Molten: show/enter output" }
)

-- if you work with html outputs:
vim.keymap.set("n", "<leader>mx", ":MoltenOpenInBrowser<CR>", { desc = "Molten: open output in browser", silent = true })
