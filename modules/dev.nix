{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # IDEs
    antigravity-cli
    helix

    # Git
    git
    lazygit

    # Shell
    ripgrep
    
  ];
}
