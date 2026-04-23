{
  inputs,
  config,
  pkgs,
  ...
}:
{
  imports = [
    ./options.nix
    ./mime.nix
    inputs.zen-browser.homeModules.beta
  ];

  # HOME SETTINGS
  home.username = config.user;
  home.homeDirectory = "/home/${config.user}";
  home.stateVersion = "25.11";
  home.file = { };
  home.sessionVariables = { };
  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  # FONTS
  fonts.fontconfig = {
    defaultFonts = {
      monospace = [ "JetBrainsMono Nerd Font" ];
      sansSerif = [ "DejaVu Sans" ];
      serif = [ "DejaVu Serif" ];
    };
  };

  # PKGS & PROGARMS
  home.packages = with pkgs; [
    _7zz-rar
    adwaita-icon-theme # For cursors
    gh
    killall
    tealdeer
    tree
  ];

  programs = {
    alacritty.enable = true;
    cargo.enable = true;
    fastfetch.enable = true;
    fd.enable = true;
    home-manager.enable = true;
    imv.enable = true;
    jq.enable = true;
    npm.enable = true;
    obs-studio.enable = true;
    ripgrep.enable = true;

    zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
    };

    btop = {
      enable = true;
      settings = {
        vim_keys = true;
      };
    };

    discord = {
      enable = true;
      package = (
        pkgs.discord.override {
          withVencord = true;
        }
      );
    };
  };
}
