{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    libreoffice
    odoo19
    evince
    thunderbird
  ];
}
