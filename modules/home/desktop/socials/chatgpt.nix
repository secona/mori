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
      inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.chatgpt
    ];
  };
}
