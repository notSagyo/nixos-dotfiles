{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [ ../noctalia/default.nix ];

  options.features.niri.enable = lib.mkEnableOption "Enable Niri";

  config = lib.mkIf config.features.niri.enable {
    services.gnome-keyring.enable = true;

    home.packages = with pkgs; [
      niri
      xwayland-satellite
    ];

    xdg.portal = {
      enable = true;

      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
        xdg-desktop-portal-gnome
      ];

      config = {
        common = {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.Secret" = "gnome-keyring";
          "org.freedesktop.impl.portal.ScreenCast" = "gnome";
          "org.freedesktop.impl.portal.Screenshot" = "gnome";
          "org.freedesktop.impl.portal.Settings" = [
            "gnome"
            "gtk"
          ];
          "org.freedesktop.impl.portal.FileChooser" = "gtk";
        };

        niri = {
          default = [ "gtk" ];
        };
      };
    };

    xdg.configFile."niri".source =
      config.lib.file.mkOutOfStoreSymlink "/home/sagyo/.dotfiles/features/niri/config/";
  };
}
