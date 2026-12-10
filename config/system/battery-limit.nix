{...}:{
  systemd.services.battery-limit = {
    description = "Set battery charge limit to 80%";
    after = [ "multi-user.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      echo 80 > /sys/class/power_supply/BAT1/charge_control_end_threshold
    '';
  };
}
