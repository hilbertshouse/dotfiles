{ config, pkgs, ... }:

let
  homeDir = config.home.homeDirectory;
  dotDir = "${homeDir}/dotfiles";
in
{
   imports = [ ./pdk.nix ];

  home.packages = with pkgs; [
    eza
    bat
    fzf
    starship
    yt-dlp
  ];

  programs.bash = {
    enable = true;
    enableCompletion = true;

    shellAliases = {
      ls = "eza --icons --git --group-directories-first";
      ll = "eza -la --icons --git --header --group-directories-first";
      cat = "bat --style=plain";
      batp = "bat --style=full";
      grep = "grep --color=auto";
      c = "clear";
      sbash = "source ~/.bashrc";
      wt = "nmcli radio wifi off; nmcli radio wifi on";
      mnt = "sudo mount /dev/sda1 Storage/";
      umnt = "sudo umount Storage/";
      lfsmnt = "sudo mount /dev/sdc1 LFS/";
      lfsumnt = "sudo umount /dev/sdc1";
      i3conf = "vim ${homeDir}/.config/i3/config";
      rebuild = "sudo nixos-rebuild switch --flake ${dotDir}#nixos";
      nixedit = "zeditor ${dotDir}";
    };

    initExtra = ''
      export i3config="${homeDir}/.config/i3/"
      export homeconfig="${dotDir}/home/"
      export nixconfig="${dotDir}/nixos/"
      export shellconfig="${dotDir}/shells/"
      export dot="${dotDir}/"

      eval "$(fzf --bash)"
      eval "$(starship init bash)"
    '';
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
