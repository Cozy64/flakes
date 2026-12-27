{ pkgs, ... }:
{

	environment.systemPackages = with pkgs; [
    intel-gpu-tools
    libva-utils
		

	];
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        intel-media-driver
        intel-compute-runtime
        vpl-gpu-rt
      ];
			extraPackages32 = with pkgs.driversi686Linux; [
      intel-media-driver
			];
    };
   };





}

