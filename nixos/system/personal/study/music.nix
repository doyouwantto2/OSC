{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    amberol
    synthesia
    reco
  ];
}
