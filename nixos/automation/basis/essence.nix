{
  config,
  pkgs,
  lib,
  ...
}:

{
  programs.gamescope = {
    enable = true;
    enableWsi = true;
  };
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    gcc.cc.lib
  ];

  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  environment.systemPackages = with pkgs; [
    # System and audio
    alsa-lib
    libinput
    udev
    playerctl
    pulseaudio

    # Networking
    curl
    netcat

    # Desktop integration
    nautilus
    xdg-desktop-portal
    xdg-desktop-portal-wlr
    xdg-desktop-portal-gnome
    xwayland-satellite

    # Development and runtime libraries
    openssl
    pkg-config
    glib
    stdenv.cc.cc.lib
    libkrb5
    keyutils
    ffmpeg

    # Dotfile management
    stow
  ];
}
