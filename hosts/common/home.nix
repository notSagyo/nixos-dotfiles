{ pkgs, inputs, ... }:
{
  imports = [
    ./mime.nix
    ../../features/ghostty/default.nix
    ../../features/nvim/default.nix
    ../../features/yazi/default.nix
  ];

  home.username = "sagyo";
  home.homeDirectory = "/home/sagyo";
  home.stateVersion = "25.11";
  home.file = { };
  home.sessionVariables = { };
  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  home.packages = with pkgs; [
    inputs.zen-browser.packages.${stdenv.hostPlatform.system}.default
    adwaita-icon-theme
    nixos-icons # Properly source icons, eg. for Noctalia shell
    killall
    rg
    tree
    # gcc
    # gnumake
    # nodejs
    # tree-sitter
    # curl
  ];

  fonts.fontconfig = {
    defaultFonts = {
      monospace = [ "JetBrainsMono Nerd Font" ];
      sansSerif = [ "DejaVu Sans" ];
      serif = [ "DejaVu Serif" ];
    };
  };

  programs = {
    alacritty.enable = true;
    cargo.enable = true;
    fastfetch.enable = true;
    fd.enable = true;
    home-manager.enable = true;
    imv.enable = true;
    jq.enable = true;
    mpv.enable = true;
    npm.enable = true;
    obs-studio.enable = true;
    ripgrep.enable = true;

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
