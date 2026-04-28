return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        nil_ls = {
          mason = false,
          -- Treesitter provides better syntax highlight. Disabled to not override treesitter.
          on_attach = function(client, _)
            client.server_capabilities.semanticTokensProvider = nil
          end,
        },
        vtsls = { mason = false },
      },
      -- -- Tresitter usually provides better syntax highlight than some LSPs.
      -- -- If available for current language, use treesitter's instead of LSP's.
      -- setup = {
      --   ["*"] = function(_, opts)
      --     local orig = opts.on_attach
      --     opts.on_attach = function(client, bufnr)
      --       if orig then
      --         orig(client, bufnr)
      --       end
      --
      --       vim.schedule(function()
      --         if vim.treesitter.highlighter.active[bufnr] then
      --           client.server_capabilities.semanticTokensProvider = nil
      --         end
      --       end)
      --     end
      --   end,
      -- },
    },
  },
}
