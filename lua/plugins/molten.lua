return {
  {
    "benlubas/molten-nvim",
    version = "^1.0.0", -- keep <2.0.0 to avoid breaking changes
    dependencies = { "3rd/image.nvim" },
    build = ":UpdateRemotePlugins",
    init = function()
      -- Molten globals MUST be set before the plugin loads (init is correct)

      -- from the docs snippet you pasted
      --
      vim.g.molten_enter_output_behavior = "open_and_enter"
      vim.g.molten_auto_open_output = false
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_wrap_output = true
      vim.g.molten_virt_text_output = false
      vim.g.molten_virt_lines_off_by_1 = false

      -- your existing settings
      vim.g.molten_output_win_max_height = 20
    end,
    -- optional: good place for keymaps (after plugin loads is fine)
    config = function()
      vim.keymap.set(
        "n",
        "<leader>mo",
        ":noautocmd MoltenEnterOutput<CR>",
        { silent = true, desc = "Molten open output" }
      )
    end,
  },

  {
    "3rd/image.nvim",
    opts = {
      backend = "kitty",
      max_width = 100,
      max_height = 12,
      max_height_window_percentage = math.huge,
      max_width_window_percentage = math.huge,
      window_overlap_clear_enabled = true,
      window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
    },
  },
}
