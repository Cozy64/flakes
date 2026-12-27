{pkgs, ...}:
{
  environment.systemPackages = with pkgs; [
  ];


  services = {
    #qemuGuest.enable = true;
    #spice-vdagentd.enable = true;

  };
  virtualisation = {
		# kvmgt (i915.enable_gvt=1) only supports legacy i915 Gen5-Gen11 iGPUs, not xe/Panther Lake
		#kvmgt.enable = true;
		spiceUSBRedirection.enable = true;
      };
}
