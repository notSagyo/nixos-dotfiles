{ config, ... }:
{
  programs.ghostty.enable = true;

  xdg.configFile."ghostty/config.ghostty".source =
    config.lib.file.mkOutOfStoreSymlink "/home/sagyo/.dotfiles/features/ghostty/config/config.ghostty";
}
