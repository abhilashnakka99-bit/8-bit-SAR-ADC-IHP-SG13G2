# 8-bit SAR ADC in IHP SG13G2 (130 nm)

A mixed-signal ADC built with open-source tools. The analog blocks are designed by hand, and the digital control logic goes from Verilog to layout with LibreLane/OpenROAD.

**Status: in progress.** The full ADC schematic is complete and converts 8 test inputs correctly in a mixed-signal simulation with typical models. Mismatch, noise and layout are still to do.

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
- [x] Capacitor DAC with built-in sampling switches: schematic and simulation
- [x] Mixed-signal simulation of the full ADC: 8 input voltages, typical models
- [ ] Full ADC: mismatch, noise and all process corners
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
| `analog/cdac.sch` | 8-bit capacitor DAC with sampling, plus a matching twin capacitor |
| `analog/dac_bit.sch` | Switches for one DAC bit |
| `analog/sample_timing.sch` | Opens the top switch before the bottom switches |
| `analog/answer_latch.sch` | Holds the comparator's answer while it resets |
| `analog/inv.sch`, `nor2.sch`, `tgate.sch` | Inverter, NOR gate and transmission gate |
| `analog/cdac_tb.sch` | DAC testbench |
| `analog/sar_adc.sch` | Full ADC |
| `analog/sar_adc_tb.sch` | Full ADC testbench |
| `rtl/sar_logic.xspice` | Gate-level model of the SAR logic for Ngspice |
| `rtl/make_xspice.py` | Rebuilds that model from `sar_logic.v` (needs Yosys) |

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

Known limit: with a 2.3 mV difference, the NMOS input pair is too slow when both inputs are below about 0.3 V. The capacitor DAC keeps the comparator inputs near 0.6 V for close decisions.

## Run the full ADC test

Inside the same container:

```bash
cd analog
xschem sar_adc_tb.sch
```

Click **Netlist**, then **Simulate**. It runs 8 conversions at 1 MS/s with the transistor-level analog circuit and a gate-level model of the SAR logic.

| Input | Expected code | Simulated code |
|---|---|---|
| 0.0023 V | 0 | 0 |
| 0.1008 V | 21 | 21 |
| 0.4008 V | 85 | 85 |
| 0.5977 V | 127 | 127 |
| 0.6023 V | 128 | 128 |
| 0.8000 V | 170 | 170 |
| 1.0008 V | 213 | 213 |
| 1.1977 V | 255 | 255 |

Results are from the schematic at 27 °C with typical models. In spot checks, code changes were within about 0.2 LSB of ideal. With fast transistors at 125 °C the one code checked was off by about half an LSB or more, which still needs work.

If you change `sar_logic.v`, run `python3 make_xspice.py` in `rtl` before simulating again.

## Tools

[IIC-OSIC-TOOLS](https://github.com/iic-jku/iic-osic-tools) container: Xschem, Ngspice, Magic, KLayout, Netgen, LibreLane.
