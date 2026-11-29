{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    zed-editor
    nixd
    nil
    nixfmt
    firefox
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
