{
  config,
  pkgs,
  lib,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    docker-compose
    mongodb-compass
    surrealist
  ];
}
