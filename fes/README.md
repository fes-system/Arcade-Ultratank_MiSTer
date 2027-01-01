# Ultra Tank on the FES DE25

This experimental MiSTer port uses the FES DE25 shell.
The `master` branch mirrors [upstream](https://github.com/MiSTer-devel/Arcade-Ultratank_MiSTer).
Port changes live on `fes`.

Launch with the game's MRA and your own matching MAME set.
High scores are not saved.

## Changes from upstream

- The top uses `sys/emu_ports.vh` from the shell, declares nets before
  use in Quartus Pro and accepts downloads without wait states.
- The project uses VHDL-2008 for component binding and port maps.
- The checked-in upstream build date is removed. The shell supplies it.
- Inferred single- and dual-port RAMs replace Cyclone V memories.
  Only connected PROM bits are stored. The T65 address bus is connected
  at full width and the video divider starts at zero.
- Unused DDR and display controls are tied off.
- A pad drives the game: fire on A (bottom), Start and Select start one
  and two players, and R is the coin. Upstream names no pad buttons.
