{inputs,...}:{
	imports=[
		inputs.irlume.nixosModules.irlume
		./config.nix
	];
	services.irlume.enable=true;

}
