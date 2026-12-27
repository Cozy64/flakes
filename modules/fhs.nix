{pkgs, ...}:
{
  services = {
    envfs.enable = true;

  };
  programs = {
    nix-ld = {
			enable = true;
			libraries = with pkgs; [
				stdenv.cc.cc.lib
        openssl
        cmake
				gnumake
				glibc
				glib
				libXtst
    		libXxf86vm
				libX11
				libXcursor
				libXrandr
				libXinerama
				libXext
				libXrender
				libXi
				libxcb
				libxkbcommon
				wayland
				mesa
				gtk3
				alsa-lib
				libpulseaudio
				zlib
				dbus
				libGL
				vulkan-loader
				fontconfig
				libdecor
				speechd
				

			];
		};


  };

}

