-- LSP plugin spec (LazyVim / lazy.nvim)
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        lua_ls = {},
        -- add more servers as you like:
        -- pyright = {},
        -- tsserver = {},
      },
    },
  },
}
