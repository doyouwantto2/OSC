{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    micro
    neovim
    antigravity
    hoppscotch
    wezterm
    kitty
  ];
}
