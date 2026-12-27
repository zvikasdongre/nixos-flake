{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    nixfmt
    ripgrep
    gpu-screen-recorder
    python314
    brightnessctl
    wakatime-cli

    # tools
    stow
    imagemagick

    # theming utilities
    nwg-look
    libsForQt5.qt5ct
    kdePackages.qt6ct
    kdePackages.qtstyleplugin-kvantum
  ];
}
