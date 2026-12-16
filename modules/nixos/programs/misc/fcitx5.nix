{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [
    inputs.catppuccin.nixosModules.catppuccin
  ];

  options.nixos.programs.misc.fcitx5 = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
  };

  config = lib.mkMerge [
    {
      catppuccin = {
        enable = lib.mkDefault true;
        autoEnable = lib.mkDefault config.nixos.programs.misc.fcitx5.enable;
      };
    }

    (lib.mkIf config.nixos.programs.misc.fcitx5.enable {
      i18n.inputMethod = {
        enable = true;
        type = "fcitx5";
        fcitx5.addons = with pkgs; [
          fcitx5-mozc
          fcitx5-gtk
        ];
        fcitx5.waylandFrontend = true;
      };

      catppuccin = {
        flavor = "mocha";
        fcitx5.enable = true;
      };

      environment.sessionVariables = {
        GTK_IM_MODULE = "fcitx";
        QT_IM_MODULE = "fcitx";
        XMODIFIERS = "@im=fcitx";
        SDL_IM_MODULE = "fcitx";
      };
    })
  ];
}
