{ ... }:
{
  imports = [ ./config.nix ];
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  programs.qylock.enable = true;
}
