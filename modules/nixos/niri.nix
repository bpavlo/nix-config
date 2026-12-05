{
  config,
  lib,
  pkgs,
  vars,
  ...
}:
let
  cfg = config.modules.nixos.niri;
in
{
  options.modules.nixos.niri.enable =
    lib.mkEnableOption "niri compositor with greetd, portals, and noctalia";
  config = lib.mkIf cfg.enable {
    niri-flake.cache.enable = false;

    programs.niri = {
      enable = true;
      package = pkgs.niri;
    };

    services.greetd.settings.default_session.user = "greeter";

    services.displayManager.noctalia-greeter = {
      enable = true;
      passwordless-sync-users = [ vars.username ];
      settings = {
        session.default = "Niri";
        keyboard = {
          layout = "us,ca,ru,ua";
          options = "grp:win_space_toggle";
        };
        cursor = {
          theme = "Adwaita";
          size = 24;
        };
        appearance = {
          scheme = "Synced";
          hide_logo = true;
          theme_mode = "dark";
        };
      };
    };

    systemd.services.greetd.serviceConfig = {
      Type = "idle";
      StandardInput = "tty";
      StandardOutput = "tty";
      StandardError = "journal";
      TTYReset = true;
      TTYVHangup = true;
      TTYVTDisallocate = true;
    };

    security.polkit.enable = true;
    # keyring is forcefully disabled because niri pulls it as default
    services.gnome.gnome-keyring.enable = lib.mkForce false;
    services.oo7.enable = true;
    security.pam.services.greetd.oo7.enable = true;
    programs.seahorse.enable = true;

    programs.ssh.enableAskPassword = true;

    services.udisks2.enable = true;
    services.gvfs.enable = true;

    services.tumbler.enable = true;

    environment.sessionVariables = {
      NIXOS_XDG_OPEN_USE_PORTAL = "1";
    };

    services.geoclue2.enable = true;

    xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-gnome
        xdg-desktop-portal-gtk
      ];
      config = {
        common = {
          default = [
            "gnome"
            "gtk"
          ];
        };
        niri = {
          default = [
            "gnome"
            "gtk"
          ];
          "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
          "org.freedesktop.impl.portal.Screenshot" = [ "gtk" ];
          "org.freedesktop.impl.portal.FileChooser" = [ "gnome" ];
          "org.freedesktop.impl.portal.Secret" = lib.mkForce [ "oo7-portal" ];
        };
      };
    };

    environment.systemPackages = with pkgs; [
      xwayland-satellite
      wl-clipboard
      qt5.qtwayland
      qt6.qtwayland
      adwaita-qt6
      swaybg
      brightnessctl
      playerctl
      grim
      slurp
      satty

      nautilus
      file-roller
      gnome-text-editor

      pwvucontrol
      pavucontrol
    ];

    programs.dconf.enable = true;

    systemd.user.services = {
      xdg-desktop-portal-gnome = {
        wantedBy = [ "graphical-session.target" ];
      };
      xdg-desktop-portal-gtk = {
        wantedBy = [ "graphical-session.target" ];
      };
    };
  };
}
