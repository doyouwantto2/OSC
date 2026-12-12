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
    noctalia
    luciole
    noctalia-greeter
    starship

    # Appearance
    papirus-icon-theme
  ];
}
