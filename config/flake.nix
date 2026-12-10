{
  description = "Main Flake";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    dms = {url= "github:AvengeMedia/DankMaterialShell"; inputs.nixpkgs.follows= "nixpkgs";};
    home-manager= {url= "github:nix-community/home-manager/master"; inputs.nixpkgs.follows= "nixpkgs";};
    zen-browser.url=  "github:youwen5/zen-browser-flake";# inputs.nixpkgs.follows= "nixpkgs";};
    qylock= {url= "github:Darkkal44/qylock"; inputs.nixpkgs.follows= "nixpkgs";};
    aagl= {url= "github:ezKEa/aagl-gtk-on-nix"; inputs.nixpkgs.follows= "nixpkgs";};
    irlume= {url= "github:archledger/irlume"; inputs.nixpkgs.follows= "nixpkgs";};
    nixvim.url= "github:nix-community/nixvim";
    nix-matlab = {url="gitlab:doronbehar/nix-matlab"; inputs.nixpkgs.follows="nixpkgs";};
  };
  outputs = { self, nixpkgs, home-manager, zen-browser,dms, qylock, irlume, aagl, nixvim,nix-matlab, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./system/link.nix
        ./packages/link.nix
        qylock.nixosModules.default
	./packages/overlays.nix
      ];
    };
  };
}
