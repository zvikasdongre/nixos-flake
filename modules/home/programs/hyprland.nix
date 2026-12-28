{
  config,
  ...
}:
{
  xdg.configFile."hypr/hyprland.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/flake/dotfiles/.config/hypr/hyprland.lua";
  xdg.configFile."hypr/config".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/flake/dotfiles/.config/hypr/config";
}
