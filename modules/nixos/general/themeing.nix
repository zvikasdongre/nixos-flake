{
  pkgs,
  ...
}:
let
  custom-whitesur-icon-theme = pkgs.whitesur-icon-theme.override {
    alternativeIcons = true;
  };
in
{
  qt = {
    enable = true;
    platformTheme = "qt5ct";
    style = "kvantum";
  };

  environment.systemPackages = with pkgs; [
    mint-cursor-themes
    custom-whitesur-icon-theme
    whitesur-gtk-theme
  ];
}
