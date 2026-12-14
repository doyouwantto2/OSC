{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Browsers
    librewolf
    brave

    # Communication
    vesktop
    slack
    concord-tui
    telegram-desktop
    teams-for-linux

    # Media
    yt-dlp
    obs-studio
    mpv
    vlc
  ];
}
