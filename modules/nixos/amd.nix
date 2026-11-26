{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.modules.nixos.amd;
in
{

  options.modules.nixos.amd.enable = lib.mkEnableOption "amd GPU";
  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      nvtopPackages.full
    ];
    services.xserver.videoDrivers = [ "amdgpu" ];
    hardware.amdgpu = {
      initrd.enable = true;
      overdrive.enable = true;
      opencl.enable = true;
    };

    services.lact = {
      enable = true;
    };
  };
}
