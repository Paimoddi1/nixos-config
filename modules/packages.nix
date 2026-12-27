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
    hyprshot
    claude-code
    inputs.lazyvim.packages.x86_64-linux.default
    inputs.mangowm.packages.x86_64-linux.default
    #terminal
    unstable.neovim
    fastfetch
    unstable.kitty
    man
    bottles
    fish
    peaclock
    sl
    starship
    git
    btop
    lua
    unzip
    tree
    inputs.riff.packages.x86_64-linux.default
    #misc
    rofi
    wmenu
    jdk21
    unstable.superfile
    lazygit
    tldr
    nerdfetch
    fzf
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
    python3
    unstable.telegram-desktop
    unstable.drift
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
  programs.dconf.enable = true;
  programs.mangowc.enable = true;
}
