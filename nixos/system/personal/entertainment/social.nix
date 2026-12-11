{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    librewolf
    brave

    vesktop
    slack
    concord-tui
    telegram-desktop
    teams-for-linux

    yt-dlp
    obs-studio
    mpv
    vlc
  ];
}
