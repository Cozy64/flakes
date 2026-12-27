{pkgs, ...}:
{
  services = {
    
    asusd = {
      enable = true;
			package = pkgs.asusctl;
		};
  };
}
