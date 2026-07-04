{
  config,
  inputs,
  pkgs,
  ...
}: let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.system};
in {
  home-manager.users.${config.user} = {config, ...}: {
    imports = [inputs.spicetify-nix.homeManagerModules.default];

    programs.spicetify = {
      enable = true;

      enabledExtensions = with spicePkgs.extensions; [
        adblock
        keyboardShortcut
      ];

      # TODO: Lags keyboardShortcut, try again in the future.
      # Available themes at: https://gerg-l.github.io/spicetify-nix/themes.html
      # theme = spicePkgs.themes.comfy;

      # Available comfy color schemes at: https://github.com/Comfy-Themes/Spicetify/blob/main/Comfy/color.ini
      # colorScheme = "rose-pine";
    };
  };
}
