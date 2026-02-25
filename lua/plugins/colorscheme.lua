return {
  "josstei/nami.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("nami").setup()
    vim.cmd([[colorscheme nami]])
  end,
}
