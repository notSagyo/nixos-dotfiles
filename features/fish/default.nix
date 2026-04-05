{ pkgs, ... }:
{
  programs.fish = {
    enable = true;
    shellAliases = {
      "home" = "home-manager switch --flake ~/.dotfiles#(hostname)";
      "rebuild" = "sudo nixos-rebuild switch --flake ~/.dotfiles#(hostname)";
      "imvr" = "find -type f -print0 | shuf -z | xargs -0 imv";
    };
    interactiveShellInit = ''
      set fish_greeting # Disable greeting
    '';
  };

  programs.bash = {
    interactiveShellInit = ''
      if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
        then
          shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
          exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
          fi
    '';
  };
}
