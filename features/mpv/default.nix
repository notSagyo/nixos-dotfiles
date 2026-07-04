{config, ...}: {
  home-manager.users.${config.user} = {config, ...}: {
    programs.mpv = {
      enable = true;

      bindings = {
        r = "cycle_values video-rotate 270 180 90 0";
      };
    };

    xdg.mimeApps.defaultApplications = {
      "video/mp4" = ["mpv.desktop"];
      "video/x-msvideo" = ["mpv.desktop"];
      "video/x-matroska" = ["mpv.desktop"];
      "video/x-flv" = ["mpv.desktop"];
      "video/x-ms-wmv" = ["mpv.desktop"];
      "video/mpeg" = ["mpv.desktop"];
      "video/ogg" = ["mpv.desktop"];
      "video/webm" = ["mpv.desktop"];
      "video/quicktime" = ["mpv.desktop"];
      "video/3gpp" = ["mpv.desktop"];
      "video/3gpp2" = ["mpv.desktop"];
      "video/x-ms-asf" = ["mpv.desktop"];
      "video/x-ogm+ogg" = ["mpv.desktop"];
      "video/x-theora+ogg" = ["mpv.desktop"];
    };
  };
}
