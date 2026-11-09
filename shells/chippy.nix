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

    # Synthesis
    yosys

    # Physical Design & Layout
    magic-vlsi
    netgen
    ngspice

    # Build & Scripting
    pyPkgs.python
    pyPkgs.cocotb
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
