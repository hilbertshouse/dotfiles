{ pkgs, ... }:

{

  imports = [
    ./modules/i3.nix
    ./modules/editors-browsers.nix
    ./modules/shell-direnv.nix
  ];

  home.username = "nishchit";
  home.homeDirectory = "/home/nishchit";
  home.stateVersion = "24.11";

  home.packages = with pkgs; [
    python3
    # Applications
    qbittorrent
    thunar
    mpv
    signal-desktop
    playerctl
    pulseaudio
    tumbler             # Thumbnail service (clears ThunarThumbnailer warning)
    ffmpegthumbnailer        # Video thumbnails via tumbler
    poppler                  # PDF thumbnails via tumbler
    thunar-archive-plugin
    file-roller              # GUI archive handler (or use xarchiver / ark)
    unzip
    zip
    p7zip
    kicad
    # Desktop / UI Utilities
    alacritty
    rofi
    feh
    picom
    xclip
    brightnessctl
    pavucontrol
    dunst
    i3status-rust

    # CLI Utilities
    htop
    ripgrep
    tree
    gnumake

    maim
    xclip
    libnotify
    copyq

    # SSH
    openssh
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # Declarative Git Configuration
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "nishchit";
        email = "nnshchit48@gmail.com";
      };
    };
  };

  # Let Home Manager install and manage itself
  programs.home-manager.enable = true;

}
