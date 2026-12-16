{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.desktop.games.kpat.enable = lib.mkEnableOption "KPatience";

  config = lib.mkIf config.desktop.games.kpat.enable {
    home.packages = [ pkgs.kdePackages.kpat ];
  };
}
