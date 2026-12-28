{...}:
{
  home-manager.users.cozy = {
    services = {
      hypridle = {
        enable = true;
        settings = {
          general = {
            after_sleep_cmd = "hyprctl eval 'hl.dsp.dpms(\"on\")'";
          };

          listener = [
            #{
            #  timeout = 60;
            #  on-timeout = "systemd-ac-power || brightnessctl -s set 1";
            #  on-resume = "brightnessctl -r";
            #}
            {
              timeout = 60;
              on-timeout = "systemd-ac-power || hyprctl eval 'hl.dsp.dpms(\"off\")'";
              on-resume = "hyprctl eval 'hl.dsp.dpms(\"on\")'";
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

