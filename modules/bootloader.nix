{ config, pkgs, ... }:

{
  boot = {
    kernelPackages = pkgs.linuxPackages_xanmod_latest;
    loader = {
      grub = {
        enable = true;
        device = "nodev"; # "nodev" is used for UEFI
        efiSupport = true;
      };
      efi = {
        canTouchEfiVariables = true;
      };
    };
    kernelModules = [ "sg" ];
    kernelParams = [
      "snd_hda_intel.dmic_detect=0"
      "snd_hda_intel.model=auto"
    ];
  };
}
