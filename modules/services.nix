{ pkgs, config, ... }:

{

  services.udev.extraRules = ''
    KERNEL=="sr[0-9]*", GROUP="optical", MODE="0660"
    KERNEL=="sg[0-9]*", GROUP="optical", MODE="0660"
  '';
  environment.sessionVariables = {
    GST_PLUGIN_SYSTEM_PATH_1_0 = "/run/current-system/sw/lib/gstreamer-1.0";
  };

  services.displayManager.sddm.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.printing.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  hardware.enableAllFirmware = true;
  hardware.firmware = [ pkgs.sof-firmware ];

  services.xserver.enable = true;
  services.xserver.xkb = {
    layout = "it";
    variant = "";
  };
}
