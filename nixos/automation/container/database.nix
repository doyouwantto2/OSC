{
  config,
  pkgs,
  lib,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    mongodb-compass
    ladybugdb
    lbug
  ];
}
