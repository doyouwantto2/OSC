{
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    zathura
    taskwarrior3
    anki
  ];
}
