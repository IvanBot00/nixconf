{ config, pkgs, ... }:

{
    # Nix Settings
    nix.settings.experimental-features = [ "nix-command flakes" ];

    # NixPkgs Settings
    nixpkgs.config.allowUnfree = true;
}
