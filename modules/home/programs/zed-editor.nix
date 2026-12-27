{
  config,
  pkgs,
  ...
}:
{
  xdg.configFile."zed/settings.json".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/flake/dotfiles/.config/zed/settings.json";
  xdg.configFile."zed/snippets".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/flake/dotfiles/.config/zed/snippets";

  programs.zed-editor = {
    enable = true;

    extensions = [
      "nix"
      "color-highlight"
      "wakatime"
    ];

    extraPackages = with pkgs; [
      nixd
      nil
      nixfmt

      color-lsp
      zed-wakatime-ls

      package-version-server
    ];
  };
}
