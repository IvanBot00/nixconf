{ config, pkgs, ... }:

{
  imports = [
    ./hardware.nix
    ../../modules/linux-desktop.nix
    ../../modules/common.nix
    ../../modules/dev.nix
    ../../modules/linux-user.nix
  ];

  networking.hostName = "nixpc";

  boot.loader.systemd-boot.enable = true;
  boot.loader.timeout = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  environment.systemPackages = with pkgs; [
    bitwarden-desktop
    fuzzel
    ghostty
    obsidian
    prismlauncher
    steam
    vlc
    wineWow64Packages.waylandFull
    yt-dlp
  ];

  users.users.navi = {
    isNormalUser = true;
    description = "Ivan";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  system.stateVersion = "25.05";
}
