{inputs,...}:{
  imports = [
    ./config.nix
    inputs.nixvim.homeModules.nixvim
  ];
  programs.nixvim.enable = true;
}
