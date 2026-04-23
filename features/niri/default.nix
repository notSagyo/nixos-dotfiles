{
  config,
  pkgs,
  ...
}:
{
  imports = [ ../noctalia/default.nix ];

  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.niri}/bin/niri-session";
      user = config.user;
    };
  };

  programs.niri.enable = true;

  home-manager.users.${config.user} =
    { config, ... }:
    {
      services.gnome-keyring.enable = true;

      home.packages = [
        pkgs.xwayland-satellite
      ];

      xdg.portal = {
        enable = true;
        extraPortals = with pkgs; [
          xdg-desktop-portal-gtk
          xdg-desktop-portal-gnome
        ];
        config.common = {
          default = "gtk";
        };
      };

      xdg.configFile."niri".source =
        config.lib.file.mkOutOfStoreSymlink "/home/${config.user}/.dotfiles/features/niri/config/";
    };
}
