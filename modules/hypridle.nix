{...}:
{
  home-manager.users.cozy = {
    services = {
      hypridle = {
        enable = true;
        settings = {
          general = {
            after_sleep_cmd = "hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'";
          };

          listener = [
            #{
            #  timeout = 60;
            #  on-timeout = "systemd-ac-power || brightnessctl -s set 1";
            #  on-resume = "brightnessctl -r";
            #}
            {
              timeout = 60;
              on-timeout = "systemd-ac-power || hyprctl dispatch 'hl.dsp.dpms({ action = \"disable\" })'";
              on-resume = "hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'";
            }
            {
              timeout = 240; 
              on-timeout = "systemd-ac-power || systemctl suspend-then-hibernate";
            }
          ];
        };

      };

    };



  };

}

