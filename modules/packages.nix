{
  pkgs,
  config,
  inputs,
  ...
}:

let
  unstable = import inputs.nixpkgs-unstable {
    system = pkgs.system;
    config.allowUnfree = true;
  };
  hypr-packages = inputs.hyprland.packages.x86_64-linux;
  autostart = import ../scripts/autostart.nix { inherit pkgs; };

in
{
  environment.systemPackages = with pkgs; [
    #hyprland
    autostart
    swaybg
    dunst
    thunar
    hyprpicker
    nwg-look
    sddm-astronaut
    inputs.lazyvim.packages.x86_64-linux.default
    inputs.mangowm.packages.x86_64-linux.default
    #terminal
    unstable.neovim
    fastfetch
    unstable.kitty
    man
    fish
    peaclock
    sl
    starship
    git
    btop
    lua
    unzip
    tree
    #misc
    rofi
    wmenu
    jdk21
    superfile
    pear-desktop
    lazygit
    tldr
    appimage-run
    unstable.discord
    localsend
    vlc
    blender
    pkgs.kdePackages.qtsvg
    unstable.steam
    unstable.gimp
    qbittorrent
    onlyoffice-desktopeditors
    chromium
    android-tools
    unstable.fetch
    krita
    obsidian
    unstable.yt-dlp
    #audio
    xfburn
    nicotine-plus
    cdrtools
    audacity
    inputs.zen-browser.packages.x86_64-linux.default
    pavucontrol
    brightnessctl
    #plug
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
    ultimate-oldschool-pc-font-pack
  ];

  programs.firefox.enable = true;
  programs.hyprland.enable = true;
  programs.dconf.enable = true;
  programs.mangowc.enable = true;
}
