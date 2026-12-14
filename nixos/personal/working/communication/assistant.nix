{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    # File synchronization
    syncthing

    # AI-assisted development
    opencode
  ];
}
