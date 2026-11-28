{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    gcc
    cmake
    ninja
    gdb
    clang-tools
  ];
}
