{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  options.desktop.socials.chatgpt.enable = lib.mkEnableOption "ChatGPT desktop";

  config = lib.mkIf config.desktop.socials.chatgpt.enable {
    home.packages = [
      (pkgs.unstable.callPackage "${inputs.chatgpt-desktop}/package.nix" { })
    ];
  };
}
