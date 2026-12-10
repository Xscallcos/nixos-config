{pkgs, ... }:
{
  imports=[
  	./users.nix
	./pipewire.nix
	./locale.nix
	./battery-limit.nix
  ];
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  console.keyMap = "colemak";

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;


  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  nixpkgs.config.allowUnfree = true;
  environment.variables.NIXOS_OZONE_WL = "1";
  system.stateVersion = "26.05";
}
