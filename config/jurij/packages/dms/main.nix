{inputs,...}:{
	imports = [
		inputs.dms.homeModules.dank-material-shell
#		./config.nix
	];
	programs.dank-material-shell = {
		enable = true;
	};
}
