{
  inputs,
  config,
  pkgs,
  ...
}: {
  imports = [
    ./options.nix
    ./mime.nix
    inputs.zen-browser.homeModules.beta
  ];

  # HOME SETTINGS
  home.username = config.user;
  home.homeDirectory = "/home/${config.user}";
  home.stateVersion = "25.11";
  home.file = {};
  home.sessionVariables = {};
  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  # FONTS
  fonts.fontconfig = {
    defaultFonts = {
      monospace = ["JetBrainsMono Nerd Font"];
      sansSerif = ["DejaVu Sans"];
      serif = ["DejaVu Serif"];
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
    wl-clipboard-rs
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

    nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 4d --keep 4";
      flake = "/home/${config.user}/.dotfiles";
    };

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
  };
}
