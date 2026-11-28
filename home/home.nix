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
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    playerctl
    pulseaudio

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

    # CLI Utilities
    htop
    ripgrep
    tree
    gnumake

    # Editor
    zed-editor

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
