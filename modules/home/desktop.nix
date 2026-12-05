{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.modules.home.desktop;
in
{
  options.modules.home.desktop.enable =
    lib.mkEnableOption "desktop apps (browsers, social, GUI tools, gaming launchers)";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      bluetui
      bitwarden-desktop
      bitwarden-cli
      faugus-launcher
      gamescope
      gthumb
      heroic
      localsend
      mpv-unwrapped
      obsidian
      papers
      qbittorrent
      signal-desktop
      slack
      telegram-desktop
      tor-browser
      tutanota-desktop
      vesktop
      wowup-cf
    ];
  };
}
