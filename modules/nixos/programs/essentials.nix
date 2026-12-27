{
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    # Essentials
    jq
    wget
    gnome-keyring
    libsecret
    dunst
    libnotify
    xstow
    efibootmgr
    usbutils
    libmtp
    glib
    wev
    # Power management
    lm_sensors

    # Common Programs
    # vscode
    nemo-with-extensions
    fastfetch
    ghostty
    gh
    cava
    stow
    atuin
    btop
    pix
    # obsidian
    zed-editor
    vlc
    mpv
    # chromium
    imagemagick

    anomaly-hex

  ];
}
