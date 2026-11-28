{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    zed-editor
    firefox
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
