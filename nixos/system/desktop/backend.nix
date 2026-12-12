{
  config,
  pkgs,
  ...
}:

{
  programs.niri.enable = true;
  programs.umbriel.enable = true;
  programs.xwayland.enable = true;

  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  environment.systemPackages = with pkgs; [
    # Desktop utilities
    cava
    wl-clipboard
    wl-screenrec

    # System information
    fastfetch
  ];
}
