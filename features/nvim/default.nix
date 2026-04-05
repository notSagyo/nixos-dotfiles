{ pkgs, config, ... }:
{
  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "/home/sagyo/.dotfiles/features/nvim/config/";

  home.packages = with pkgs; [
    markdownlint-cli2
    nil
  ];
}
