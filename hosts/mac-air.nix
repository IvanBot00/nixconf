{ pkgs, ... }:

{
    imports = [
	../modules/common.nix
    ];

    nixpkgs.hostPlatform = "aarch64-darwin";

    system.defaults.NSGlobalDomain."com.apple.swipescrolldirection" = false;
   
    system.stateVersion = 6;
    system.primaryUser = "ivan"; 
}
