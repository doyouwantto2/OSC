{
  user,
  config,
  pkgs,
  ...
}:

{
  imports = [
    ./automation/automation.nix
    ./desktop/desktop.nix
    ./personal/personal.nix
    ./secrets/secrets.nix
  ];

  nixpkgs.hostPlatform = user.system;
}
