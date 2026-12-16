{
  inputs,
  pkgs,
  lib,
  config,
  ...
}:
{
  options.desktop.files.luciole = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
  };

  config = lib.mkIf config.desktop.files.luciole.enable {
    home.packages = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
