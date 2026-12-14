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
    dux-gop
    dux-greeter
    starship

    # Appearance
    papirus-icon-theme
  ];
}
