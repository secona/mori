{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.desktop.media.spotify.enable = lib.mkEnableOption "the Spotify desktop client";

  config = lib.mkIf config.desktop.media.spotify.enable {
    home.packages = [ pkgs.spotify ];
  };
}
