return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      -- NixOS: Don't try to install JS regex support via generic binaries
      install_jsregexp = false,
      -- If you want to use the Nix-provided compilers (Method 3), 
      -- ensure auto_install is true so it uses your gcc/gnumake
      auto_install = true,
    },
  },
}
