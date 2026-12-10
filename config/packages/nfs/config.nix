{...}:{
  fileSystems."/mnt/server-games" = {
    device = "10.198.234.27:/raid/games"; 
    fsType = "nfs";
    options = [
      "x-systemd.automount"
      "noauto"
      "x-systemd.idle-timeout=600"
      "rw"
      "hard"
      "noatime"
      "rsize=1048576"
      "wsize=1048576"
      "nfsvers=4.2"
      "_netdev"
    ];
  };
}
