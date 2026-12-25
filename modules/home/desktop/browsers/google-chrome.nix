{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.desktop.browsers.google-chrome = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
  };

  config = lib.mkIf config.desktop.browsers.google-chrome.enable {
    home.packages = [ pkgs.google-chrome ];

    xdg.mimeApps = {
      defaultApplications = {
        "application/xhtml+xml" = "google-chrome.desktop";
        "application/x-extension-htm" = "google-chrome.desktop";
        "application/x-extension-html" = "google-chrome.desktop";
        "application/x-extension-shtml" = "google-chrome.desktop";
        "application/x-extension-xht" = "google-chrome.desktop";
        "application/x-extension-xhtml" = "google-chrome.desktop";
        "text/html" = "google-chrome.desktop";
        "x-scheme-handler/about" = "google-chrome.desktop";
        "x-scheme-handler/chrome" = "google-chrome.desktop";
        "x-scheme-handler/http" = "google-chrome.desktop";
        "x-scheme-handler/https" = "google-chrome.desktop";
        "x-scheme-handler/unknown" = "google-chrome.desktop";
        "x-scheme-handler/webcal" = "google-chrome.desktop";
      };
    };
  };
}
