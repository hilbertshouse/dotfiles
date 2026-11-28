{ pkgs }:

let
  # Pin Python to 3.13 so cocotb evaluates successfully on unstable
  pyPkgs = pkgs.python313Packages;
in
pkgs.mkShell {
  name = "asic-design-env";

  buildInputs = with pkgs; [
    # RTL Simulation & Waveforms
    iverilog
    verilator
    gtkwave
    xschem

    # Synthesis
    yosys
    openroad

    # Physical Design & Layout
    magic-vlsi
    netgen
    ngspice
    klayout

    # Build & Scripting
    pyPkgs.python
    pyPkgs.cocotb
    git
    gnumake
    cmake
    gcc
    tcl
    tk

    gettext
  ];

  env = {
    PDK = "gf180mcuC";
  };

  shellHook = ''
    export PDK_ROOT="''${PDK_ROOT:-$HOME/.volare}"
    export PDK_PATH="$PDK_ROOT/$PDK"

    if [ -d "$PDK_PATH" ]; then
      export MAGIC_RC="$PDK_PATH/libs.tech/magic/$PDK.magicrc"
      export NETGEN_SETUP="$PDK_PATH/libs.tech/netgen/netgenrc"

      echo "================================================="
      echo " Hardware & ASIC Design Workspace Ready!         "
      echo " Active PDK: $PDK                                "
      echo " Tools available: yosys, magic, netgen, klayout  "
      echo "================================================="
    else[cite: 3]
      echo "================================================="
      echo " WARNING: PDK not found at $PDK_PATH             "
      echo " Run volare fetch to install gf180mcuC.          "
      echo "================================================="
    fi
  '';
}
