return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        nil_ls = { mason = false },
        vtsls = { mason = false },
      },
    },
  },
}
