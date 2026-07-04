{
  config,
  pkgs,
  lib,
  ...
}: {
  environment.sessionVariables = {
    EDITOR = "nvim";
  };

  home-manager.users.${config.user} = {config, ...}: {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      vimAlias = true;
      viAlias = true;
      withNodeJs = false;
      withPython3 = false;
      withRuby = false;

      extraPackages = [
        # --- Nix Development ---
        pkgs.alejandra
        pkgs.nil

        # --- System, Config & Docs ---
        pkgs.clang
        pkgs.markdownlint-cli2
        pkgs.shellcheck
        pkgs.shfmt
        pkgs.stylua
        pkgs.taplo
        pkgs.tree-sitter

        # --- Web ---
        pkgs.eslint
        pkgs.prettierd
        pkgs.tailwindcss
        pkgs.vscode-langservers-extracted
        pkgs.vtsls
      ];

      plugins = [pkgs.vimPlugins.nvim-treesitter.withAllGrammars];
    };

    xdg.mimeApps.defaultApplications = {
      "text/plain" = "nvim.desktop";
      "text/english" = "nvim.desktop";
      "text/x-makefile" = "nvim.desktop";
      "text/x-c++hdr" = "nvim.desktop";
      "text/x-c++src" = "nvim.desktop";
      "text/x-chdr" = "nvim.desktop";
      "text/x-csrc" = "nvim.desktop";
      "text/x-java" = "nvim.desktop";
      "text/x-moc" = "nvim.desktop";
      "text/x-pascal" = "nvim.desktop";
      "text/x-tcl" = "nvim.desktop";
      "text/x-tex" = "nvim.desktop";
      "application/x-shellscript" = "nvim.desktop";
      "text/x-c" = "nvim.desktop";
      "text/x-c++" = "nvim.desktop";
      "application/xml" = "nvim.desktop";
      "text/xml" = "nvim.desktop";
    };

    xdg.configFile."nvim/init.lua".enable = lib.mkForce false;
    xdg.configFile."nvim".source =
      config.lib.file.mkOutOfStoreSymlink "/home/${config.user}/.dotfiles/features/nvim/config/";
  };
}
