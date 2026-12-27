{
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      22000 # Syncthing
      80
      443
    ];
  };
}
