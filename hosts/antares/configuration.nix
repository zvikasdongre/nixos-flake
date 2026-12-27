{
  pkgs,
  lib,
  nix-cachyos-kernel,
  ...
}:
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    ../../modules/nixos
  ];

  nixpkgs.overlays = [
    nix-cachyos-kernel.overlays.pinned
  ];

  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto-x86_64-v4;

  # Use the GRUB 2 boot loader.
  boot.loader = {
    timeout = 10;

    efi = {
      efiSysMountPoint = "/boot/efi";
      canTouchEfiVariables = true;
    };

    grub = {
      enable = true;
      gfxmodeEfi = "1600x1200x32,auto";
      efiSupport = true;
      efiInstallAsRemovable = false; # Otherwise /boot/EFI/BOOT/BOOTX64.EFI isn't generated
      devices = [ "nodev" ];
      useOSProber = false;
      extraEntriesBeforeNixOS = false;

      extraEntries = ''
        menuentry "Linux Mint" --class linuxmint --class gnu-linux --class gnu --class os {
          insmod part_gpt
          insmod ext2

          search --no-floppy --fs-uuid --set=root ecbee46f-8de4-42a1-8129-f027a44ce230

          linux /boot/vmlinuz \
            root=UUID=ecbee46f-8de4-42a1-8129-f027a44ce230 \
            ro quiet splash

          initrd /boot/initrd.img
        }
      '';
    };
  };

  networking.hostName = "antares";

  # Install firefox.
  programs.firefox.enable = true;
  programs.chromium.enable = true;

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

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
    ];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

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
