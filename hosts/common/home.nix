{
  config,
  pkgs,
  ...
}: {
  imports = [
    ./options.nix
  ];

  # HOME SETTINGS
  home.username = config.user;
  home.homeDirectory = "/home/${config.user}";
  home.stateVersion = "25.11";
  home.file = {};
  home.sessionVariables = {};
  home.sessionPath = ["$HOME/.local/bin"];

  # FONTS
  fonts.fontconfig = {
    defaultFonts = {
      monospace = ["JetBrainsMono Nerd Font"];
      sansSerif = ["DejaVu Sans"];
      serif = ["DejaVu Serif"];
    };
  };

  # CURSOR
  home.pointerCursor = {
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 16;
    gtk.enable = true;
  };

  #XDG
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "image/gif" = ["imv.desktop"];
      "image/jpeg" = ["imv.desktop"];
      "image/png" = ["imv.desktop"];
      "image/webp" = ["imv.desktop"];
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
    bun.enable = true;
    cargo.enable = true;
    fastfetch.enable = true;
    fd.enable = true;
    home-manager.enable = true;
    imv.enable = true;
    jq.enable = true;
    obs-studio.enable = true;
    ripgrep.enable = true;

    nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 4d --keep 4";
      flake = "/home/${config.user}/.dotfiles";
    };

    btop = {
      enable = true;
      settings = {
        vim_keys = true;
        theme_background = false;
      };
    };
  };
}
