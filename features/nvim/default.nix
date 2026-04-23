{ config, pkgs, ... }:
{
  environment.sessionVariables = {
    EDITOR = "nvim";
  };

  home-manager.users.${config.user} =
    { config, osConfig, ... }:
    {
      home.packages = with pkgs; [
        markdownlint-cli2
        nil
      ];

      programs.neovim = {
        enable = true;
        defaultEditor = true;
        vimAlias = true;
        viAlias = true;
        withNodeJs = false;
        withPython3 = false;
        withRuby = false;
      };

      xdg.configFile."nvim".source =
        config.lib.file.mkOutOfStoreSymlink "/home/${config.user}/.dotfiles/features/nvim/config/";
    };
}
