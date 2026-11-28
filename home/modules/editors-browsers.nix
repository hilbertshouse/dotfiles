{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    zed-editor
    nixd
    nil
    nixfmt-rfc-style
    firefox
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
