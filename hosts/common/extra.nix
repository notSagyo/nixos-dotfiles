# Non-essential apps for entertainment enabled hosts and full personal environments.
{
  config,
  pkgs,
  ...
}: {
  imports = [
    ../../features/discord
    ../../features/spicetify
  ];

  services.cloudflare-warp.enable = true;

  programs.steam.enable = true;

  home-manager.users.${config.user} = {config, ...}: {
    programs = {
      # opencode.enable = true;
    };
  };
}
