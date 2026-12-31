{
  pkgs,
  ...
}:
{
  imports = [
    ./fastfetch.nix
    ./foot.nix
    ./ghostty.nix
    ./git.nix
    ./hyprland.nix
    ./librewolf.nix
    ./niri.nix
    ./noctalia.nix
    ./nvf.nix
    ./prismlauncher.nix
    ./qbittorrent.nix
    ./starship.nix
    ./zed-editor.nix
  ];

  # Packages with default configs
  home.packages = with pkgs; [
    nemo-with-extensions
    gh
    cava
    atuin
    btop
    pix
    # vlc
    mpv

    anomaly-hex
  ];
}
