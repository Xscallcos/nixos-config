{ inputs, ... }:
{
  imports = [
    ./config.nix
    inputs.aagl.nixosModules.default
  ];
}
