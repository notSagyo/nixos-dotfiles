{
  config,
  pkgs,
  ...
}: {
  home-manager.users.${config.user} = {config, ...}: {
    programs.discord = {
      enable = true;
      package = (
        pkgs.discord.override {
          withVencord = true;
        }
      );
    };

    xdg.configFile."Vencord".source =
      config.lib.file.mkOutOfStoreSymlink "/home/${config.user}/.dotfiles/features/discord/config/Vencord";
  };
}
