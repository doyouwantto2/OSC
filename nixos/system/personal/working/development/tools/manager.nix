{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    micro
    opencode-desktop
    neovim
    hoppscotch
    wezterm
    kitty
  ];
}
