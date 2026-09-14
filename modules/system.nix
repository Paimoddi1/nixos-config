{ pkgs, config, ... }:

{
  # Ottimizzazione automatica dello spazio
  nix.settings.auto-optimise-store = true;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;

  services.xserver.xkb.layout = "it";
  console.keyMap = "it";

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-vaapi-driver
      mesa
    ];
  };
  hardware.enableAllFirmware = true;
  zramSwap.enable = true;
  powerManagement.cpuFreqGovernor = "performance";
  programs.gamemode.enable = true;
  xdg.portal = {
    enable = true;
    config.common.default = "*";
  };
  environment.variables = {
    XKB_DEFAULT_LAYOUT = "it";
  };
}
