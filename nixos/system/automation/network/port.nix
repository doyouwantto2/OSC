{
  config,
  pkgs,
  lib,
  ...
}:

{
  networking.firewall.enable = true;

  networking.firewall.trustedInterfaces = [
    "cni0"
    "flannel.1"
    "tailscale0"
  ];

  networking.hosts = {
    "127.0.0.1" = [
      "code.homelab"
      "affine.homelab"
      "penpot.homelab"
    ];
  };

  networking.firewall.allowedTCPPorts = [
    80
    443
    3000
    8080
    5432
    5430
    3306
    6379
    8000
    9000
    5173
    5678
    4173
    1024
    2049
    11434
    5001
    5002
    7860
    8899
    9090
    1433
    6334
    6333
    6443
  ];

  networking.firewall.allowedUDPPorts = [
    53
    67
    68
    123
  ];

  services.k3s.enable = true;
  services.k3s.role = "server";
  services.k3s.extraFlags = toString [
    "--write-kubeconfig-mode=644"
  ];
}
