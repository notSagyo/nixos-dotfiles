return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        jsonls = { mason = false },
        nil_ls = {
          mason = false,
          -- Treesitter provides better syntax highlight. Disabled to not override treesitter.
          on_attach = function(client, _)
            client.server_capabilities.semanticTokensProvider = nil
          end,
        },
        vtsls = { mason = false },
      },
    },
  },
}
