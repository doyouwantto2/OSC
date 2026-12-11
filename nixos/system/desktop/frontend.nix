{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    quickshell
    dux-shell
    starship
    papirus-icon-theme
  ];
}
