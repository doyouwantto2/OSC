{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    # Editors and development applications
    micro
    opencode-desktop
    neovim
    hoppscotch

    # Terminal emulators
    wezterm
    kitty
  ];
}
