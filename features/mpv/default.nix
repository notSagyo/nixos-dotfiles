{ config, ... }:
{
  home-manager.users.${config.user} =
    { config, ... }:
    {
      programs.mpv = {
        enable = true;

        bindings = {
          r = "cycle_values video-rotate 270 180 90 0";
        };
      };

      xdg.mimeApps.defaultApplications = {
        "video/mp4" = [ "mpv.desktop" ];
        "video/x-matroska" = [ "mpv.desktop" ]; # .mkv
        "video/webm" = [ "mpv.desktop" ];
        "video/quicktime" = [ "mpv.desktop" ]; # .mov
      };
    };
}
