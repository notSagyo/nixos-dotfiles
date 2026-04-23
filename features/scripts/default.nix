{ ... }:
{
  environment.extraInit = ''
    export PATH="$HOME/.dotfiles/features/scripts/bin:$HOME/.local/bin:$PATH"
  '';
}
