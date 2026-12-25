{
  lib,
  config,
  ...
}:
{
  options.dev.tools.gh-dash = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
  };

  config = lib.mkIf config.dev.tools.gh-dash.enable {
    dev.tools.gh.enable = true;

    programs.gh-dash = {
      enable = true;
    };
  };
}
