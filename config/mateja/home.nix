{pkgs,...}:
{
  imports = [
    ./packages/kitty/main.nix
    ./packages/dolphin/main.nix
    ./packages/firefox/main.nix
    ./packages/brightnessctl/main.nix
    ./packages/alacritty/main.nix
    ./packages/hyprlauncher/main.nix
    ./packages/quickshell/main.nix
    ./packages/dms-shell/main.nix
  ];
  home.username = "mateja";
  home.homeDirectory = "/home/mateja";
  home.stateVersion = "26.05";
  home.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake /config#nixos";
    fm = "sudo -E yazi";
    svim = "sudo -E nvim";
  };
  programs.bash.enable = true;
}
