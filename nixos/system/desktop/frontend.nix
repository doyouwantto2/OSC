{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    # Shells and prompt
    quickshell
    dux-shell
    starship

    # Appearance
    papirus-icon-theme
  ];
}
