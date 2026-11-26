{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    micro
    opencode
    opencode-desktop
    neovim
    hoppscotch
    wezterm
    kitty
  ];
}
