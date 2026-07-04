{config, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../common/default.nix
    ../common/extra.nix
    ../../features/niri
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "melinoe";
  networking.networkmanager.enable = true;

  environment.sessionVariables = {
    FLAKE = "/home/${config.user}/.dotfiles";
  };

  #TODO: Remove if DL speed improves from nix official cache.
  nix.settings.substituters = ["https://aseipp-nix-cache.global.ssl.fastly.net"];

  services = {
    upower.enable = true;

    tlp = {
      enable = true;
      pd.enable = true;

      settings = {
        # Default profiles.
        TLP_AUTO_SWITCH = 0;
        TLP_DEFAULT_MODE = "SAV";

        PLATFORM_PROFILE_ON_AC = "balanced";
        PLATFORM_PROFILE_ON_BAT = "low-power";
        PLATFORM_PROFILE_ON_SAVE = "low-power";

        # CPU settings.
        CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
        CPU_SCALING_GOVERNOR_ON_SAV = "powersave";

        CPU_ENERGY_PERF_POLICY_ON_AC = "balance_performance";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";
        CPU_ENERGY_PERF_POLICY_ON_SAV = "power";

        CPU_BOOST_ON_AC = 1;
        CPU_BOOST_ON_BAT = 0;
        CPU_BOOST_ON_SAV = 0;

        # Disable screen modifications that improve battery usage.
        AMDGPU_ABM_LEVEL_ON_AC = 0;
        AMDGPU_ABM_LEVEL_ON_BAT = 1;
        AMDGPU_ABM_LEVEL_ON_SAV = 1;
      };
    };
  };

  system.stateVersion = "25.11";
}
