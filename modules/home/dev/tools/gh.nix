{ lib, config, ... }:
{
  options.dev.tools.gh.enable = lib.mkEnableOption "GitHub CLI";

  config = lib.mkIf config.dev.tools.gh.enable {
    programs.gh.enable = true;
  };
}
