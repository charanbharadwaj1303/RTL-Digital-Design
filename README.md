# RTL Digital Design

![RTL Digital Design diagram](docs/images/example-flow.svg)

**Verilog and digital verification**

Part of [Charan's completed-project portfolio](https://github.com/charanbharadwaj1303). The earlier project summary identifies Verilog and testbenches as this collection's focus.

## Publication status

Original RTL exercises and waveforms were not retrieved. This edition includes a **newly reconstructed educational example**, not a recovered historical design: an 8-bit synchronous enabled counter with an active-high synchronous reset.

## Contents

- [Counter](examples/reconstructed/counter.v)
- [Self-checking testbench](tests/counter_tb.v)
- [Technical notes](docs/TECHNICAL_NOTES.md)
- [Provenance](PROVENANCE.md)

## Simulation

With Icarus Verilog installed, run from the repository root:

```sh
iverilog -g2012 -s counter_tb -o counter_sim examples/reconstructed/counter.v tests/counter_tb.v
vvp counter_sim
```

The testbench checks reset priority, enabled counting, hold, and overflow. No FPGA synthesis, timing closure, resource utilisation, board testing, or historical simulation results are claimed.

See the [reproduction and evidence guide](docs/REPRODUCTION.md) and [validation record](docs/VALIDATION.md).
