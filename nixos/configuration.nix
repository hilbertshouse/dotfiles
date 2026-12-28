{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  fonts.packages = with pkgs; [
    font-awesome
    nerd-fonts.symbols-only
    # Optional: a patched monospace Nerd Font
    # nerd-fonts.jetbrains-mono
  ];

  # Ensures system-wide icon lookup works across window managers
  environment.pathsToLink = [ "/share/icons" ];

  services.gvfs.enable = true; # Recycle bin (Trash), removable media, MTP/SMB
  programs.dconf.enable = true;
  services.dbus.enable = true; # Required for D-Bus service activation (tumbler / gvfs / dconf)

  # Storage Mount
  fileSystems."/home/nishchit/Storage" = {
    device = "/dev/disk/by-uuid/e6742a57-d2f2-4283-9945-ae1514675be8";
    fsType = "ext4";
    options = [ "nofail" ];
  };

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 3;

  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  # Networking
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Time & Localization
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_GB.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };

  # Graphical Environment (X11 + i3)
  services.xserver = {
    enable = true;
    xkb = {
      layout = "us";
      variant = "";
    };
    windowManager.i3 = {
      enable = true;
      extraPackages = with pkgs; [ dmenu i3status ];
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];
    config.common.default = "gtk";
  };

  services.displayManager = {
    enable = true;
    #sessionPackages = [ pkgs.i3 ];
    autoLogin.enable = true;
    autoLogin.user = "nishchit";

    #ly = {
    #  enable = true;
    #  x11Support = true; # set false if using Wayland-only sessions
    #  settings = {
    #    animate = true;
    #    animation = "cmatrix";
    #  };
    #};
  };

  # Enable sound with PipeWire
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # User Account Definition
  users.users.nishchit = {
    isNormalUser = true;
    description = "Nishchit";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  # Flakes & Nix CLI settings
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true; # Deduplicates files in /nix/store via hardlinks
  };

  environment.systemPackages = with pkgs; [
    adwaita-icon-theme
    hicolor-icon-theme
    keepassxc
    libsecret
    vim
    wget
    git
    pciutils
    usbutils
    xorg.xauth
   # xorg.xutils
  ];

  nix.gc = {
    automatic = true;
    dates = "boot"; # Runs on every system startup
    options = "--delete-older-than 2d";
  };

  system.stateVersion = "26.05";
}
