# 8-bit SAR ADC in IHP SG13G2 (130 nm)

A mixed-signal ADC built with open-source tools. The analog blocks are designed by hand, and the digital control logic goes from Verilog to layout with LibreLane/OpenROAD.

**Status: in progress.** The SAR logic passes its RTL test, and the comparator schematic passes its first simulation. The capacitor DAC is next.

## Target specification

| Parameter | Target |
|---|---|
| Resolution | 8 bits |
| Sample rate | 1 MS/s |
| Clock | 10 MHz (10 cycles per conversion) |
| Supply and reference | 1.2 V |
| Input range | 0 to 1.2 V |
| Step size (LSB) | 4.69 mV |
| Process | IHP SG13G2, 130 nm |

These are design targets, not measured results.

## How it works

1. The sampling switch closes and the held voltage follows the input.
2. The switch opens and freezes that voltage.
3. The SAR logic tries one bit at a time, from bit 7 down to bit 0. The DAC turns each guess into a voltage, and the comparator checks whether the input is higher.
4. A bit stays 1 if the input is at or above the guess. Otherwise it is cleared.
5. After 8 comparisons the result is copied to `dout` and `done` goes high for one clock.

## Progress

- [x] SAR logic (RTL)
- [x] Comparator (StrongARM latch): schematic and first simulation
- [ ] Comparator: offset from device mismatch
- [ ] Capacitor DAC
- [ ] Sampling switch
- [ ] Mixed-signal simulation of the full ADC
- [ ] SAR logic layout (LibreLane)
- [ ] Analog layout
- [ ] DRC and LVS
- [ ] Post-layout simulation (ENOB, INL, DNL, power)

## Files

| File | Purpose |
|---|---|
| `rtl/sar_logic.v` | SAR control logic |
| `rtl/sar_tb.v` | Self-checking testbench with an ideal switch, DAC and comparator |
| `analog/comparator.sch` | StrongARM comparator, 11 transistors (Xschem) |
| `analog/comparator.sym` | Symbol for the comparator |
| `analog/comparator_tb.sch` | Comparator testbench (Ngspice) |

## Run the RTL test

Needs Icarus Verilog and, for waveforms, GTKWave.

```bash
cd rtl
iverilog -g2012 -o sim sar_tb.v sar_logic.v && vvp sim
gtkwave sar.vcd
```

The test converts one 0.8 V input step by step, then checks all 256 output codes against an ideal analog front end.

## Run the comparator test

Inside the IIC-OSIC-TOOLS container, with the `ihp-sg13g2` PDK selected:

```bash
cd analog
xschem comparator_tb.sch
```

Click **Netlist**, then **Simulate**. The test makes four decisions near a 0.775 V input level, with `vinp` 50 mV and 2.3 mV (half an LSB) above and below `vinn`. All four are correct with typical models at 27 °C.

Known limit: with a 2.3 mV difference, the NMOS input pair is too slow when both inputs are below about 0.3 V. The capacitor DAC will keep the comparator inputs near 0.6 V for close decisions.

## Tools

[IIC-OSIC-TOOLS](https://github.com/iic-jku/iic-osic-tools) container: Xschem, Ngspice, Magic, KLayout, Netgen, LibreLane.
