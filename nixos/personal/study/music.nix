{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    amberol
    musescore
    reco
  ];
}
