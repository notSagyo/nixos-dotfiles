{
  config,
  pkgs,
  inputs,
  ...
}: {
  home-manager.users.${config.user} = {config, ...}: {
    imports = [inputs.noctalia.homeModules.default];

    home.packages = [
      pkgs.adw-gtk3
    ];

    programs.noctalia-shell.enable = true;

    # GTK
    dconf.settings."org/gnome/desktop/interface".gtk-theme = "adw-gtk3";

    # BTOP
    programs.btop.settings.color_theme = "noctalia";

    xdg.configFile."noctalia".source =
      config.lib.file.mkOutOfStoreSymlink "/home/${config.user}/.dotfiles/features/noctalia/config/";
  };
}
