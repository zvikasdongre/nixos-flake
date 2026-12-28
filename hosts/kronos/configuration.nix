{
  pkgs,
  lib,
  ...
}:
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    ../../modules/nixos
  ];

  boot.loader = {
    limine.enable = true;
    limine.enableEditor = true;
    efi.canTouchEfiVariables = true;
  };

  networking.hostName = "kronos";

  security.wrappers.btop = {
    source = "${pkgs.btop}/bin/btop";
    capabilities = "cap_perfmon+ep";
    owner = "root";
    group = "root";
  };

  users.users.vikas = {
    password = "changeme";
    isNormalUser = true;
    description = "Vikas Dongre";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = [ ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
    ];
  };

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    substituters = lib.mkForce [
      "https://nixos-cache-proxy.cofob.dev"
    ];
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  environment.variables.XDG_RUNTIME_DIR = "/run/user/$UID";

  documentation.doc.enable = false;

  system.stateVersion = "25.05";
}
