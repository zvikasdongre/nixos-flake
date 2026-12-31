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

  boot.kernelParams = [
    "intel_pstate=active"
    "i915.enable_guc=3" # Enable GuC submission & HuC firmware loading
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
      intel-media-driver # VA-API (iHD)
      vpl-gpu-rt # Intel Quick Sync / oneVPL
      intel-compute-runtime # OpenCL & Level Zero
    ];
  };

  hardware.enableRedistributableFirmware = true;
  hardware.cpu.intel.updateMicrocode = true;

  services.thermald.enable = true;
  services.tuned.enable = false;
  services.power-profiles-daemon.enable = true;

  # Automatic performance boost on demand (games, builds, renders)
  programs.gamemode = {
    enable = true;
    settings = {
      general = {
        renice = 10;
      };
      custom = {
        start = "${pkgs.power-profiles-daemon}/bin/powerprofilesctl set performance";
        end = "${pkgs.power-profiles-daemon}/bin/powerprofilesctl set balanced";
      };
    };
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

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    LIBVA_DRIVER_NAME = "iHD";
  };

  environment.variables.XDG_RUNTIME_DIR = "/run/user/$UID";

  documentation.doc.enable = false;

  system.stateVersion = "25.05";
}
