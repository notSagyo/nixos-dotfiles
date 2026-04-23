{ config, pkgs, ... }:
{
  home-manager.users.${config.user} =
    { config, ... }:
    {
      programs.yazi = {
        enable = true;
        package = pkgs.yazi.override { _7zz = pkgs._7zz-rar; };
        shellWrapperName = "y";
      };

      xdg.configFile."yazi".source =
        config.lib.file.mkOutOfStoreSymlink "/home/${config.user}/.dotfiles/features/yazi/config/";
    };
}
