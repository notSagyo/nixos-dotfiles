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
      toml = { "taplo" },
    },

    formatters = {
      ["markdownlint-cli2"] = {
        args = { "--fix", "$FILENAME" },
        env = {
          MARKDOWNLINT_CLI2_CONFIG = vim.json.encode({
            config = { MD022 = false, MD032 = false },
          }),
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
