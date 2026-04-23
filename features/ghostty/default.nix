{ config, ... }:
{
  home-manager.users.${config.user} =
    { config, ... }:
    {
      programs.ghostty.enable = true;
      xdg.configFile."ghostty/config.ghostty".source =
        config.lib.file.mkOutOfStoreSymlink "/home/${config.user}/.dotfiles/features/ghostty/config/config.ghostty";
    };
}
