{pkgs, ...}:
{
  swapDevices =[{ 
			device = "/swapfile"; 
			size = 20 * 1024;
			priority = 0;
    }];  
}

