{
  xdg = {
    mime.enable = true;
    portal = {
      enable = true;
      # extraPortals = [pkgs.xdg-desktop-portal-gtk];
      config = {
        common.default = [ "hyprland" ];
        hyprland = {
          default = [ "hyprland" ];
        };
      };
    };
  };
}
