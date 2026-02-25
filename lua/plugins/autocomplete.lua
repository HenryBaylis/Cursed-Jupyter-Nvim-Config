return {
  -- Disable mini.completion (THIS is the one biting you)
  { "nvim-mini/mini.completion", enabled = false },

  -- Disable nvim-cmp just in case
  { "hrsh7th/nvim-cmp", enabled = false },

  -- Disable blink.cmp if present
  { "saghen/blink.cmp", enabled = false },

  -- Disable AI suggestion plugins if installed
  { "zbirenbaum/copilot.lua", enabled = false },
  { "Exafunction/codeium.nvim", enabled = false },
  { "supermaven-inc/supermaven-nvim", enabled = false },
}
