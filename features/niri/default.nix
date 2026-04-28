{
  config,
  pkgs,
  ...
}: {
  imports = [../noctalia/default.nix];

  programs.niri.enable = true;

  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.niri}/bin/niri-session";
      user = config.user;
    };
  };

  environment.systemPackages = with pkgs; [
    xdg-desktop-portal-gnome
    xdg-desktop-portal-gtk
    xwayland-satellite
  ];

  environment.extraInit = ''
    export PATH="$HOME/.dotfiles/features/niri/bin:$PATH"
  '';

  home-manager.users.${config.user} = {config, ...}: {
    services.gnome-keyring.enable = true;

    xdg.portal = {
      enable = true;
      extraPortals = [
        pkgs.xdg-desktop-portal-gtk
        pkgs.xdg-desktop-portal-gnome
      ];
      config.common = {
        default = "gtk";
        "org.freedesktop.impl.portal.ScreenCast" = "gnome";
      };
    };

    xdg.configFile."niri".source =
      config.lib.file.mkOutOfStoreSymlink "/home/${config.user}/.dotfiles/features/niri/config/";
  };
}
