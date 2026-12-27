{pkgs, ...}:
  {
      services = {
      openssh = {
        enable = true;
        ports = [ 6969 ];
        settings = {
          # Add your public key to ~/.ssh/authorized_keys before setting PasswordAuthentication = false
          PasswordAuthentication = true;
          #AllowUsers = null; # Allows all users by default. Can be [ "user1" "user2" ]
          #UseDns = true;
          #X11Forwarding = false;
          PermitRootLogin = "no";
        };

      };
    };

  }
