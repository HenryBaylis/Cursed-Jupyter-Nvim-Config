return {
  {
    "quarto-dev/quarto-nvim",
    ft = { "quarto", "markdown" },
    dependencies = {
      "jmbuhr/otter.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    opts = {
      lspFeatures = {
        enabled = true, -- IMPORTANT (otherwise Quarto won't auto-activate)
        languages = { "r", "python", "rust" },
        chunks = "all",
        diagnostics = {
          enabled = true,
          triggers = { "BufWritePost" },
        },
        completion = {
          enabled = false,
        },
      },
      codeRunner = {
        enabled = true,
        default_method = "molten",
        -- optional, but helps avoid “why is it using slime” surprises
        ft_runners = {
          quarto = "molten",
          markdown = "molten",
          python = "molten",
          r = "molten",
        },
      },
    },
    config = function(_, opts)
      require("quarto").setup(opts)

      -- Keymaps for quarto runner
      local runner = require("quarto.runner")
      vim.keymap.set("n", "<localleader>rc", runner.run_cell, { desc = "Quarto: run cell" })
      vim.keymap.set("n", "<localleader>ra", runner.run_above, { desc = "Quarto: run cell and above" })
      vim.keymap.set("n", "<localleader>rA", runner.run_all, { desc = "Quarto: run all cells" })
      vim.keymap.set("n", "<localleader>rl", runner.run_line, { desc = "Quarto: run line" })
      vim.keymap.set("v", "<localleader>r", runner.run_range, { desc = "Quarto: run visual range" })

      -- Auto-activate so you *don’t* have to manually :QuartoActivate
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "quarto", "markdown" },
        callback = function()
          -- The maintainer explicitly recommends :QuartoActivate when runner isn't initialized
          -- (especially for markdown). :contentReference[oaicite:3]{index=3}
          pcall(vim.cmd, "QuartoActivate")
        end,
      })
    end,
  },
}
