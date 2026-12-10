{pkgs,lib,...}:{
  imports = [
    ./packages/zen-browser/main.nix
    ./packages/qdirstat/main.nix
    ./packages/ladybird/main.nix
    ./packages/jellyfin-mpv-shim/main.nix
    ./packages/kdenlive/main.nix
    ./packages/mediawriter/main.nix
    ./packages/dms/main.nix
    ./packages/bottom/main.nix
    ./packages/nixvim/main.nix
    ./packages/yazi/main.nix
    ./packages/nautilus/main.nix
    ./packages/alacritty/main.nix
    ./packages/brightnessctl/main.nix
    ./packages/lutris/main.nix
    ./packages/element-desktop/main.nix
    ./packages/mumble/main.nix
    ./packages/xwayland-satellite/main.nix
    ./packages/chromium/main.nix
    ./packages/wl-clipboard/main.nix
    ./packages/prismlauncher/main.nix
  ];
home.sessionVariables = {
  GIO_EXTRA_MODULES = lib.mkAfter "${pkgs.gvfs}/lib/gio/modules";
};
home.packages = with pkgs; [
  gvfs
];
  home.username = "jurij";
  home.homeDirectory = "/home/jurij";
  home.stateVersion = "26.05";
  programs.bash.enable = true;
  home.shellAliases = {
  rebuild = "sudo nixos-rebuild switch --flake /config#nixos";
  fm = "sudo -E yazi";
  svim = "sudo -E nvim";
};
}
