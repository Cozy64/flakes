{pkgs, ...}:
{
	environment.systemPackages = with pkgs; [
  polkit_gnome
		

	];


  programs = {
    uwsm.enable = true;
    hyprland = {
      enable = true;
      withUWSM = true;
      #systemd.setPath.enable = true;
    #package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    #portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;    
    };
  };

  home-manager.users.cozy = { config, ... }: {
    xdg.configFile."hypr/hyprland.lua" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/cozy/system/configs/hypr/hyprland.lua";
      force = true;
    };
  };

  services = {
  };

}
