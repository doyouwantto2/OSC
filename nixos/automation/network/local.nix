{
  config,
  pkgs,
  lib,
  ...
}:
{
  networking.extraHosts = ''
    127.0.0.1 localhost.localdev
    127.0.0.1 api.localdev
    127.0.0.1 app.localdev
    127.0.0.1 db.localdev
    127.0.0.1 ollama.localdev
    127.0.0.1 kobold.localdev
    127.0.0.1 ai.localdev
    127.0.0.1 llm.localdev
    127.0.0.1 stable.localdev
    127.0.0.1 textgen.localdev
  '';

  services.tailscale.enable = true;
  networking.nftables.enable = true;
  networking.firewall = {
    enable = true;
    trustedInterfaces = [ config.services.tailscale.interfaceName ];
    allowedUDPPorts = [ config.services.tailscale.port ];
  };

  # Avoid iptables-compat translation on nftables-only systems.
  systemd.services.tailscaled.serviceConfig.Environment = [
    "TS_DEBUG_FIREWALL_MODE=nftables"
  ];

  # Avoid waiting for VPN connectivity during boot.
  systemd.network.wait-online.enable = false;
  boot.initrd.systemd.network.wait-online.enable = false;
}
