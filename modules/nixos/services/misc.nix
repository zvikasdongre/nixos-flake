{ lib, pkgs, ... }:
{
  services.xserver.enable = false;

  # Enable Android UDEV rules
  services.udev.enable = true;

  services.gvfs.enable = true;
  services.udisks2.enable = true;

  services.greetd.enable = true;
  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      appearance.hide_logo = true;
      cursor.size = 24;
      keyboard.layout = "us";
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
    };
  };

  services.logind.settings.Login = {
    HandlePowerKey = "ignore";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  services.upower.enable = true;
  services.power-profiles-daemon.enable = lib.mkDefault false;
  services.tuned.enable = lib.mkDefault true;

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;

}
