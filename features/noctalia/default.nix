{
  pkgs,
  inputs,
  config,
  ...
}:
{
  imports = [ inputs.noctalia.homeModules.default ];

  home.packages = [ inputs.noctalia.packages.${pkgs.system}.default ];

  xdg.configFile."noctalia".source =
    config.lib.file.mkOutOfStoreSymlink "/home/sagyo/.dotfiles/features/noctalia/config/";
}
