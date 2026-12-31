{ pkgs, ... }:

{
    imports = [
	../modules/common.nix
    ];

    nixpkgs.hostPlatform = "aarch64-darwin";
   
    system.stateVersion = 6;
    system.primaryUser = "ivan"; 
}
