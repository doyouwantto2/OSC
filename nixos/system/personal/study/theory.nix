{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    zathura
    geek-life
    anki
  ];
}
