{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.modules.nixos.intel;
in
{

  options.modules.nixos.intel.enable = lib.mkEnableOption "Intel GPU";
  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      nvtopPackages.full
      intel-gpu-tools
    ];
    services.xserver.videoDrivers = [ "modesetting" ];
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        intel-media-driver
        vpl-gpu-rt
        intel-compute-runtime
      ];
    };

    environment.sessionVariables = {
      LIBVA_DRIVER_NAME = "iHD";
      GSK_RENDERER = "ngl";
    };

    services.lact = {
      enable = true;
    };
  };
}
