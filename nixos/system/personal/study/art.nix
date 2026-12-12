{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Drawing, modeling, and diagrams
    krita
    blender
    drawio
    penpot-desktop

    # Text art
    figlet
  ];
}
