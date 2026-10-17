{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    libreoffice
    evince
    thunderbird
    protonmail-bridge
    protonmail-bridge-gui
    protonmail-export
  ];
}
