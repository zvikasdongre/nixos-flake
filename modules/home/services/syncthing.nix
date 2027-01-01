{
  config,
  ...
}:
{
  services.syncthing = {
    enable = true;
    settings = {
      devices = {
        "Phone" = {
          id = "NBXAHLS-PNGADP7-PASPMOP-UEPS2TF-NIEJDDU-3LTY2PL-HABI2Z7-6VLGYA5";
        };
      };

      folders = {
        "ObsidianVault" = {
          path = "${config.home.homeDirectory}/ObsidianVault";
          devices = [ "Phone" ];
        };
        "Documents" = {
          path = "${config.home.homeDirectory}/Documents";
          devices = [ "Phone" ];
        };
      };
    };
  };

}
