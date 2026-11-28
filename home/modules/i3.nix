{ config, ... }:

{
  xdg.configFile = {
    "i3/config".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/config/i3/config";
    "i3status/config".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/config/i3status/config";
  };
}
