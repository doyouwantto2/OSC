{
  config,
  pkgs,
  lib,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    beekeeper-studio
    docker-compose
    mongodb-compass
    surrealist
  ];
}
