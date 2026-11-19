{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    micro
    neovim
    antigravity-ide
    antigravity-cli
    hoppscotch
    wezterm
    kitty
  ];
}
