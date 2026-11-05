{ pkgs, inputs, ... }:

{
  home.username = "nishchit";
  home.homeDirectory = "/home/nishchit";
  home.stateVersion = "24.11";

  home.packages = with pkgs; [
    # Applications
    firefox
    qbittorrent
    thunar
    mpv # Added media player
    inputs.zen-browser.packages."${pkgs.system}".default

    # Desktop / UI Utilities
    alacritty
    rofi
    feh
    picom
    flameshot
    xclip
    brightnessctl
    pavucontrol
    dunst # Notification daemon for desktop notifications
    python3Packages.py3status

    # CLI Utilities
    htop
    ripgrep
    tree
    gnumake
  ];

  # Declarative Git Configuration
  # NEW (working)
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
