{
  pkgs,
  inputs,
  config,
  ...
}:
{
  imports = [ inputs.noctalia.homeModules.default ];

  home.packages = [ inputs.noctalia.packages.${pkgs.system}.default ];

  programs.btop.settings = {
    color_theme = "noctalia";
  };

  xdg.configFile."noctalia".source =
    config.lib.file.mkOutOfStoreSymlink "/home/sagyo/.dotfiles/features/noctalia/config/";
}
