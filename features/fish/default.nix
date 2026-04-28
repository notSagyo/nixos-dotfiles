{
  config,
  pkgs,
  ...
}: {
  programs.fish.enable = true;

  programs.bash = {
    enable = true;
    interactiveShellInit = ''
      if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
        then
          shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
          exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
      fi
    '';
  };

  home-manager.users.${config.user} = {
    home.packages = [
      pkgs.libnotify
    ];

    programs.fish = {
      enable = true;
      plugins = [
        {
          name = "done";
          src = pkgs.fishPlugins.done;
        }
      ];
      shellAliases = {
        "home" = "home-manager switch --flake ~/.dotfiles#${config.networking.hostName}";
        "rebuild" = "sudo nixos-rebuild switch --flake ~/.dotfiles#${config.networking.hostName}";
        "imvr" = "find -type f -print0 | shuf -z | xargs -0 imv";
      };
      interactiveShellInit = ''
        set fish_greeting

        # VI Bindings
        fish_vi_key_bindings
        function fish_user_key_bindings
            bind -M insert \cf accept-autosuggestion
            bind \cf accept-autosuggestion
        end

        # Set settings for https://github.com/franciscolourenco/done
        set -U __done_min_cmd_duration 10000
        set -U __done_notification_urgency_level low
      '';
    };
  };
}
