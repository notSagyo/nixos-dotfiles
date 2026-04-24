return {
  "stevearc/conform.nvim",
  ---@type conform.setupOpts
  opts = {
    formatters_by_ft = {
      angular = { "prettier" },
      css = { "prettier" },
      graphql = { "prettier" },
      html = { "prettier" },
      json = { "prettier" },
      jsonc = { "prettier" },
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      typescript = { "prettier" },
      typescriptreact = { "prettier" },
      vue = { "prettier" },
      css = { "prettier" },
      scss = { "prettier" },
      less = { "prettier" },
      yaml = { "prettier" },
      markdown = { "markdownlint-cli2" },
      nix = { "alejandra" },
    },

    formatters = {
      ["markdownlint-cli2"] = {
        args = {
          "--config",
          vim.fn.stdpath("config") .. "/lua/plugins/resources/.markdownlint-cli2.yaml",
          "--fix",
          "$FILENAME",
        },
      },

      prettier = {
        prepend_args = function()
          if vim.bo.ft == "jsonc" then
            return { "--trailing-comma", "none" }
          end
          return {}
        end,
      },
    },
  },
}
