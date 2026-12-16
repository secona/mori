{
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [
    inputs.catppuccin.homeModules.catppuccin
  ];

  options.desktop.ui.catppuccin = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
  };

  config = lib.mkMerge [
    {
      catppuccin = {
        enable = lib.mkDefault true;
        autoEnable = lib.mkDefault config.desktop.ui.catppuccin.enable;
      };

      home.pointerCursor.enable = lib.mkIf (
        config.catppuccin.enable && config.catppuccin.cursors.enable
      ) (lib.mkDefault true);
    }

    (lib.mkIf config.desktop.ui.catppuccin.enable {
      catppuccin = {
        flavor = "mocha";
        cursors.enable = true;
        cursors.accent = "dark";
      };
    })
  ];
}
