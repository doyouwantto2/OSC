{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    librewolf
    brave

    vesktop
    discordo
    slack
    telegram-desktop
    teams-for-linux

    yt-dlp
    obs-studio
    mpv
    vlc
  ];
}
