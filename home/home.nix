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
    mpv
    inputs.zen-browser.packages."${pkgs.system}".default
    playerctl

    # Desktop / UI Utilities
    alacritty
    rofi
    feh
    picom
    flameshot
    xclip
    brightnessctl
    pavucontrol
    dunst
    i3status

    # CLI Utilities
    htop
    ripgrep
    tree
    gnumake
  ];

  # Declarative XDG Config Symlinks for Window Manager & Status Bar
  xdg.configFile = {
    "i3".source = ../config/i3;
    "i3status".source = ../config/i3status;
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
