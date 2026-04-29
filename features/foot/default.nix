{config, ...}: {
  home-manager.users.${config.user} = {config, ...}: {
    programs.foot.enable = true;

    xdg.configFile."foot".source =
      config.lib.file.mkOutOfStoreSymlink "/home/${config.user}/.dotfiles/features/foot/config";
  };
}
