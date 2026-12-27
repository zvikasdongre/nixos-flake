{
  pkgs,
  ...
}: {
  fonts = {
    packages = with pkgs; [
      jetbrains-mono
      ubuntu-sans
      noto-fonts
      nerd-fonts.jetbrains-mono
    ];
    fontconfig = {
      defaultFonts = {
        serif = [
          "Liberation Serif"
        ];
        sansSerif = [
          "Ubuntu Sans"
        ];
        monospace = ["JetBrains Mono"];
      };
    };
    fontDir.enable = true;
  };
}
