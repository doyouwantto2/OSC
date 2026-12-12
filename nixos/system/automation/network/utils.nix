{
  config,
  pkgs,
  lib,
  ...
}:

{
  networking.networkmanager.enable = true;

  environment.systemPackages = with pkgs; [
    nmap
    tshark
    dnsutils
    iperf3
    proton-vpn
    netdiscover
  ];

  programs.mtr.enable = true;

  services.avahi.enable = lib.mkForce false;
  services.openssh.enable = lib.mkDefault true;
}
