{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.modules.nixos.nvidia;
in
{

  options.modules.nixos.nvidia.enable = lib.mkEnableOption "NVIDIA GPU";
  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      nvtopPackages.full
    ];

    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia = {
      open = true;
      modesetting.enable = true;
      powerManagement.enable = true;
    };

    services.lact = {
      enable = true;
    };
  };
}
