{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    libreoffice
    odoo18
    evince
    thunderbird
  ];
}
