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
  ];

  nixpkgs.hostPlatform = user.system;
}
