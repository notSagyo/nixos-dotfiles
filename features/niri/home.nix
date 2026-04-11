{
  config,
  pkgs,
  ...
}:
{
  imports = [ ../noctalia/default.nix ];

  services.gnome-keyring.enable = true;

  home.packages = with pkgs; [
    xwayland-satellite
    niri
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
    };
  };

  xdg.configFile."niri".source =
    config.lib.file.mkOutOfStoreSymlink "/home/sagyo/.dotfiles/features/niri/config/";
}
