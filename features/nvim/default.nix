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
        pkgs.alejandra
        pkgs.clang
        pkgs.eslint
        pkgs.markdownlint-cli2
        pkgs.nil
        pkgs.prettier
        pkgs.stylua
        pkgs.tree-sitter
        pkgs.typescript
        pkgs.typescript-language-server
        pkgs.vtsls
      ];

      plugins = [pkgs.vimPlugins.nvim-treesitter.withAllGrammars];
    };

    xdg.configFile."nvim/init.lua".enable = lib.mkForce false;
    xdg.configFile."nvim".source =
      config.lib.file.mkOutOfStoreSymlink "/home/${config.user}/.dotfiles/features/nvim/config/";
  };
}
