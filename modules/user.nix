{ pkgs, config, ... }:

{
  users.users.paimoddi = {
    isNormalUser = true;
    description = "paimoddi";
    extraGroups = [
      "networkmanager"
      "wheel"
      "optical"
      "adbusers"
    ];
    packages = with pkgs; [
      #  thunderbird
    ];
  };

  security.wrappers.cdrecord = {
    owner = "root";
    group = "cdrom";
    source = "${pkgs.cdrtools}/bin/cdrecord";
    capabilities = "cap_sys_resource,cap_sys_rawio+ep";
    permissions = "u+rx,g+rx,o+rx";
  };
}
