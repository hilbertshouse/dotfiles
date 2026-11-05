{ pkgs }:

pkgs.mkShell {
  name = "asic-design-env";

  buildInputs = with pkgs; [
    # RTL Simulation & Waveforms
    verilog
    verilator
    gtkwave

    # Synthesis
    yosys

    # Physical Design & Layout
    magic-vlsi
    netgen
    ngspice

    # Build & Scripting
    python3
    python3Packages.cocotb
    git
    gnumake
    cmake
    gcc
    tcl
    tk
  ];

  shellHook = ''
    echo "================================================="
    echo " Hardware & ASIC Design Workspace Ready!         "
    echo " Tools available: yosys, magic, netgen, iverilog "
    echo "================================================="
  '';
}
