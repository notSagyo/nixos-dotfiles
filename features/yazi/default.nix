{ config, pkgs, ... }:
{
  programs.yazi = {
    enable = true;
    package = pkgs.yazi.override { _7zz = pkgs._7zz-rar; };
  };

  xdg.configFile."yazi".source =
    config.lib.file.mkOutOfStoreSymlink "/home/sagyo/.dotfiles/features/yazi/config/";
}
