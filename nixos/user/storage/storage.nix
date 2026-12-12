{
  config,
  lib,
  ...
}:

let
  dotfiles = "${config.home.homeDirectory}/Projects/OSC/nixos/user/storage/dotfiles";

  mkDotfile =
    subpath:
    lib.mkForce {
      source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${subpath}";
      force = true;
    };
in
{
  home.file = {
    "${config.xdg.configHome}/nvim" = mkDotfile "nvim";
    "${config.xdg.configHome}/cava" = mkDotfile "cava";
    "${config.xdg.configHome}/wezterm" = mkDotfile "wezterm";
    "${config.xdg.configHome}/rofi" = mkDotfile "rofi";
    "${config.xdg.configHome}/swappy" = mkDotfile "swappy";
    "${config.xdg.configHome}/hypr" = mkDotfile "hypr";
    "${config.xdg.configHome}/yazi" = mkDotfile "yazi";
    "${config.xdg.configHome}/fastfetch" = mkDotfile "fastfetch";
    "${config.xdg.configHome}/zathura" = mkDotfile "zathura";
    "${config.xdg.configHome}/niri" = mkDotfile "niri";
    "${config.xdg.configHome}/starship.toml" = mkDotfile "starship.toml";
    ".face" = mkDotfile ".face";
  };
}
