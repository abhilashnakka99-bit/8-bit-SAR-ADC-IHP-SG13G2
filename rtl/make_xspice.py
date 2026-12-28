#!/usr/bin/env python3
"""Turn sar_logic.v into a gate-level model that ngspice can run beside the analog circuit.

Run from the rtl folder:   python3 make_xspice.py
Needs Yosys. Writes sar_logic.xspice. Run it again whenever sar_logic.v changes.
"""
import json, subprocess

TOP, VDD = "sar_logic", 1.2
subprocess.run(["yosys", "-q", "-p",
    f"read_verilog {TOP}.v; synth -flatten -top {TOP}; "
    "dfflegalize -cell $_DFF_PN0_ x -cell $_DFF_PN1_ x; "
    "abc -g AND,OR,XOR; opt_clean; write_json sar_logic.json"], check=True)
mod = json.load(open("sar_logic.json"))["modules"][TOP]

order = ["clk", "rst_n", "start", "comp", "sample", "dac", "dout", "done"]
pins, bridges_in, bridges_out = [], [], []
for port in order:
    p = mod["ports"][port]
    bits = p["bits"]
    for i in reversed(range(len(bits))):
        name = port if len(bits) == 1 else f"{port}{i}"
        pins.append(name)
        (bridges_in if p["direction"] == "input" else bridges_out).append((name, f"n{bits[i]}"))

net = lambda c, pin: f"n{c['connections'][pin][0]}"
gates = {"$_AND_": "d_and", "$_OR_": "d_or", "$_XOR_": "d_xor"}
body, used = [], set()
for i, c in enumerate(mod["cells"].values()):
    t = c["type"]
    if t in gates:
        body.append(f"a{i} [{net(c,'A')} {net(c,'B')}] {net(c,'Y')} m_{gates[t]}"); used.add(gates[t])
    elif t == "$_NOT_":
        body.append(f"a{i} {net(c,'A')} {net(c,'Y')} m_inv")
    elif t in ("$_DFF_PN0_", "$_DFF_PN1_"):
        s, r = ("NULL", "rst") if t.endswith("0_") else ("rst", "NULL")
        body.append(f"a{i} {net(c,'D')} {net(c,'C')} {s} {r} {net(c,'Q')} NULL m_dff")
    else:
        raise SystemExit(f"unexpected cell {t}")
rst_n = dict(bridges_in)["rst_n"]

out = ["* Gate-level model of sar_logic.v, made by make_xspice.py. Do not edit by hand.",
       f".subckt {TOP} " + " ".join(pins),
       "abin [" + " ".join(a for a, _ in bridges_in) + "] [" + " ".join(d for _, d in bridges_in) + "] m_adc",
       "about [" + " ".join(d for _, d in bridges_out) + "] [" + " ".join(a for a, _ in bridges_out) + "] m_dac",
       f"arst {rst_n} rst m_inv", *body,
       f".model m_adc adc_bridge(in_low={VDD/2-0.1:.2f} in_high={VDD/2+0.1:.2f} rise_delay=10p fall_delay=10p)",
       f".model m_dac dac_bridge(out_low=0 out_high={VDD} out_undef={VDD/2} t_rise=50p t_fall=50p)",
       ".model m_inv d_inverter(rise_delay=30p fall_delay=30p)",
       *[f".model m_{g} {g}(rise_delay=50p fall_delay=50p)" for g in sorted(used)],
       ".model m_dff d_dff(clk_delay=150p set_delay=150p reset_delay=150p ic=2)",
       ".ends"]
open("sar_logic.xspice", "w").write("\n".join(out) + "\n")
import os; os.remove("sar_logic.json")
print(f"Wrote sar_logic.xspice: {len(body)} gates and flip-flops")
