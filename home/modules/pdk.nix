{ config, ... }:

let
  pdkRoot = "${config.home.homeDirectory}/.volare";
  pdk = "gf180mcuC";
  pdkPath = "${pdkRoot}/${pdk}";
  stdCellDir = "${pdkPath}/libs.ref/gf180mcu_fd_sc_mcu7t5v0";
in
{
  home.sessionVariables = {
    PDK_ROOT = pdkRoot;
    PDK = pdk;
    PDK_PATH = pdkPath;
    GF180_STDCELL_DIR = stdCellDir;
    GF180_TECH_LEF = "${stdCellDir}/techlef/gf180mcu_fd_sc_mcu7t5v0__nom.tlef";
    GF180_LEF = "${stdCellDir}/lef/gf180mcu_fd_sc_mcu7t5v0.lef";
    GF180_LIB_TT = "${stdCellDir}/lib/gf180mcu_fd_sc_mcu7t5v0__tt_025C_3v30.lib";
  };

  programs.bash.initExtra = ''
    if [ -d "${pdkPath}" ]; then
      export MAGIC_RC="${pdkPath}/libs.tech/magic/${pdk}.magicrc"
      export NETGEN_SETUP="${pdkPath}/libs.tech/netgen/netgenrc"
    fi
  '';
}
