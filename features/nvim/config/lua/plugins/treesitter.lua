return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      auto_install = false,
      ensure_installed = {},
      -- NixOS: Don't try to install JS regex support via generic binaries
      install_jsregexp = false,
    },
  },
}
