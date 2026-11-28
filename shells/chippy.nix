{ pkgs }:

let
  # Pin Python to 3.13 so cocotb evaluates successfully on unstable
  pyPkgs = pkgs.python313Packages;[cite: 3]
in
pkgs.mkShell {
  name = "asic-design-env";[cite: 3]

  buildInputs = with pkgs; [
    # RTL Simulation & Waveforms
    iverilog[cite: 3]
    verilator[cite: 3]
    gtkwave[cite: 3]
    xschem[cite: 3]

    # Synthesis[cite: 3]
    yosys[cite: 3]
    openroad[cite: 3]

    # Physical Design & Layout[cite: 3]
    magic-vlsi[cite: 3]
    netgen[cite: 3]
    ngspice[cite: 3]
    klayout

    # Build & Scripting[cite: 3]
    pyPkgs.python[cite: 3]
    pyPkgs.cocotb[cite: 3]
    git[cite: 3]
    gnumake[cite: 3]
    cmake[cite: 3]
    gcc[cite: 3]
    tcl[cite: 3]
    tk[cite: 3]

    gettext[cite: 3]
  ];

  env = {
    PDK = "gf180mcuC";[cite: 3]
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
