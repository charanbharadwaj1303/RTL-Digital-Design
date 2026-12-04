# Counter example

This is a newly reconstructed example architecture:

```text
clock + synchronous reset + enable → 8-bit register and incrementer → count
```

Reset takes priority over enable. Counting wraps modulo 256. With enable low, the register holds its value. The reset must be asserted across a rising clock edge; no asynchronous reset or power-up state is promised.

The testbench samples one time unit after the rising edge to allow nonblocking assignments to settle. Inputs change on falling edges to avoid testbench races.

Original exercise specifications, target FPGA, synthesis constraints, waveforms, and contribution records are unavailable. This example cannot establish historical results.
