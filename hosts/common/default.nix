{
  config,
  pkgs,
  ...
}: {
  imports = [
    ./options.nix
    ../../features/fish
    ../../features/foot
    ../../features/mpv
    ../../features/nvim
    ../../features/scripts
    ../../features/starship
    ../../features/yazi
    ../../features/zen
  ];

  # DATE & TIME
  time.timeZone = "America/Argentina/Buenos_Aires";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "es_AR.UTF-8";
    LC_IDENTIFICATION = "es_AR.UTF-8";
    LC_MEASUREMENT = "es_AR.UTF-8";
    LC_MONETARY = "es_AR.UTF-8";
    LC_NAME = "es_AR.UTF-8";
    LC_NUMERIC = "es_AR.UTF-8";
    LC_PAPER = "es_AR.UTF-8";
    LC_TELEPHONE = "es_AR.UTF-8";
    LC_TIME = "es_AR.UTF-8";
  };

  # USERS
  users.users.${config.user} = {
    isNormalUser = true;
    description = config.user;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  # NIX & NIXPKGS CONFIG
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    use-xdg-base-directories = true;
  };

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnfreePredicate = _: true;

  environment.sessionVariables = {
    TERMINAL = "foot";

    # Clean home folder
    CARGO_HOME = "$HOME/.local/share/cargo";
    HISTFILE = "$HOME/.local/state/bash/history";
    PYTHONHISTFILE = "$HOME/.local/state/python/history";
    W3M_DIR = "$HOME/.local/share/w3m";
    WGETRC = "$HOME/.config/wgetrc";
  };

  systemd.user.tmpfiles.rules = [
    "d %h/.local/share/cargo 0755 - - -"
    "d %h/.local/share/w3m 0755 - - -"
    "d %h/.local/state/bash 0755 - - -"
    "d %h/.local/state/python 0755 - - -"
  ];

  # FONTS
  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      dejavu_fonts
      liberation_ttf
      freefont_ttf
      noto-fonts
      noto-fonts-color-emoji
      nerd-fonts.jetbrains-mono
    ];
    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = ["JetBrainsMono Nerd Font"];
        sansSerif = ["DejaVu Sans"];
        serif = ["DejaVu Serif"];
      };
    };
  };

  # SERVICES
  services = {
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    xserver.xkb = {
      layout = "us";
      variant = "";
    };

    # Not needed
    speechd.enable = false;
  };

  # PKGS
  environment.systemPackages = with pkgs; [
    wget
  ];

  # PROGRAMS
  programs = {
    git.enable = true;
    tmux.enable = true;

    # Not needed
    nano.enable = false;
  };

  # HOME-MANAGER
  home-manager = {
    extraSpecialArgs = {inherit (config) user;};
    users.${config.user} = import ./home.nix;
  };
}
