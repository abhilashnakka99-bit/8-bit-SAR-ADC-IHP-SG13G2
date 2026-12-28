v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 300 -230 300 -300 {}
N 300 -170 300 -70 {}
N 300 70 300 100 {}
N 600 -230 600 -300 {}
N 600 -170 600 -70 {}
N 600 70 600 100 {}
N 900 -230 900 -300 {}
N 900 -170 900 -70 {}
N 900 70 900 100 {}
N 1200 -230 1200 -300 {}
N 1200 -170 1200 -70 {}
N 1200 70 1200 100 {}
N 1500 -230 1500 -300 {}
N 1500 -170 1500 -70 {}
N 1500 70 1500 100 {}
N 1800 -230 1800 -300 {}
N 1800 -170 1800 -70 {}
N 1800 70 1800 100 {}
N 2100 -230 2100 -300 {}
N 2100 -170 2100 -70 {}
N 2100 70 2100 100 {}
N 2400 -230 2400 -300 {}
N 2400 -170 2400 -70 {}
N 2400 70 2400 100 {}
N 2700 -230 2700 -300 {}
N 2700 -170 2700 -70 {}
N 90 -300 2820 -300 {}
N -50 -300 -140 -300 {}
N 3220 -300 3700 -300 {}
N 3300 -300 3300 -230 {}
N 3300 -170 3300 -70 {}
N 3600 -300 3600 -230 {}
N 3600 -170 3600 -70 {}
T {8-bit capacitor DAC with built-in sampling} -300 -520 0 0 0.80 0.80 {}
T {One unit = 2 um x 2 um, about 6.4 fF. Sizes 128, 64, 32, 16, 8, 4, 2, 1, plus one extra unit = 256 units} -300 -460 0 0 0.35 0.35 {}
T {After sampling:  top = vcm - vin + (code / 256) x 1.2 V} -300 -425 0 0 0.35 0.35 {}
C {sg13g2_pr/cap_cmim.sym} 300 -200 0 0 {name=C7
model=cap_cmim
w=2.0e-6
l=2.0e-6
m=128
mm_ok=1
spiceprefix=X
}
C {dac_bit.sym} 300 0 0 0 {name=x7}
C {lab_pin.sym} 300 -110 0 1 {name=l1 sig_type=std_logic lab=b7}
C {lab_pin.sym} 220 -30 0 0 {name=l2 sig_type=std_logic lab=vin}
C {lab_pin.sym} 220 0 0 0 {name=l3 sig_type=std_logic lab=smp}
C {lab_pin.sym} 220 30 0 0 {name=l4 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 380 -20 0 1 {name=l5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 380 20 0 1 {name=l6 sig_type=std_logic lab=VSS}
C {ipin.sym} 300 100 0 0 {name=p1 lab=d7}
T {bit 7} 260 140 0 0 0.35 0.35 {}
C {sg13g2_pr/cap_cmim.sym} 600 -200 0 0 {name=C6
model=cap_cmim
w=2.0e-6
l=2.0e-6
m=64
mm_ok=1
spiceprefix=X
}
C {dac_bit.sym} 600 0 0 0 {name=x6}
C {lab_pin.sym} 600 -110 0 1 {name=l7 sig_type=std_logic lab=b6}
C {lab_pin.sym} 520 -30 0 0 {name=l8 sig_type=std_logic lab=vin}
C {lab_pin.sym} 520 0 0 0 {name=l9 sig_type=std_logic lab=smp}
C {lab_pin.sym} 520 30 0 0 {name=l10 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 680 -20 0 1 {name=l11 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 680 20 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {ipin.sym} 600 100 0 0 {name=p2 lab=d6}
T {bit 6} 560 140 0 0 0.35 0.35 {}
C {sg13g2_pr/cap_cmim.sym} 900 -200 0 0 {name=C5
model=cap_cmim
w=2.0e-6
l=2.0e-6
m=32
mm_ok=1
spiceprefix=X
}
C {dac_bit.sym} 900 0 0 0 {name=x5}
C {lab_pin.sym} 900 -110 0 1 {name=l13 sig_type=std_logic lab=b5}
C {lab_pin.sym} 820 -30 0 0 {name=l14 sig_type=std_logic lab=vin}
C {lab_pin.sym} 820 0 0 0 {name=l15 sig_type=std_logic lab=smp}
C {lab_pin.sym} 820 30 0 0 {name=l16 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 980 -20 0 1 {name=l17 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 980 20 0 1 {name=l18 sig_type=std_logic lab=VSS}
C {ipin.sym} 900 100 0 0 {name=p3 lab=d5}
T {bit 5} 860 140 0 0 0.35 0.35 {}
C {sg13g2_pr/cap_cmim.sym} 1200 -200 0 0 {name=C4
model=cap_cmim
w=2.0e-6
l=2.0e-6
m=16
mm_ok=1
spiceprefix=X
}
C {dac_bit.sym} 1200 0 0 0 {name=x4}
C {lab_pin.sym} 1200 -110 0 1 {name=l19 sig_type=std_logic lab=b4}
C {lab_pin.sym} 1120 -30 0 0 {name=l20 sig_type=std_logic lab=vin}
C {lab_pin.sym} 1120 0 0 0 {name=l21 sig_type=std_logic lab=smp}
C {lab_pin.sym} 1120 30 0 0 {name=l22 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 1280 -20 0 1 {name=l23 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1280 20 0 1 {name=l24 sig_type=std_logic lab=VSS}
C {ipin.sym} 1200 100 0 0 {name=p4 lab=d4}
T {bit 4} 1160 140 0 0 0.35 0.35 {}
C {sg13g2_pr/cap_cmim.sym} 1500 -200 0 0 {name=C3
model=cap_cmim
w=2.0e-6
l=2.0e-6
m=8
mm_ok=1
spiceprefix=X
}
C {dac_bit.sym} 1500 0 0 0 {name=x3}
C {lab_pin.sym} 1500 -110 0 1 {name=l25 sig_type=std_logic lab=b3}
C {lab_pin.sym} 1420 -30 0 0 {name=l26 sig_type=std_logic lab=vin}
C {lab_pin.sym} 1420 0 0 0 {name=l27 sig_type=std_logic lab=smp}
C {lab_pin.sym} 1420 30 0 0 {name=l28 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 1580 -20 0 1 {name=l29 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1580 20 0 1 {name=l30 sig_type=std_logic lab=VSS}
C {ipin.sym} 1500 100 0 0 {name=p5 lab=d3}
T {bit 3} 1460 140 0 0 0.35 0.35 {}
C {sg13g2_pr/cap_cmim.sym} 1800 -200 0 0 {name=C2
model=cap_cmim
w=2.0e-6
l=2.0e-6
m=4
mm_ok=1
spiceprefix=X
}
C {dac_bit.sym} 1800 0 0 0 {name=x2}
C {lab_pin.sym} 1800 -110 0 1 {name=l31 sig_type=std_logic lab=b2}
C {lab_pin.sym} 1720 -30 0 0 {name=l32 sig_type=std_logic lab=vin}
C {lab_pin.sym} 1720 0 0 0 {name=l33 sig_type=std_logic lab=smp}
C {lab_pin.sym} 1720 30 0 0 {name=l34 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 1880 -20 0 1 {name=l35 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1880 20 0 1 {name=l36 sig_type=std_logic lab=VSS}
C {ipin.sym} 1800 100 0 0 {name=p6 lab=d2}
T {bit 2} 1760 140 0 0 0.35 0.35 {}
C {sg13g2_pr/cap_cmim.sym} 2100 -200 0 0 {name=C1
model=cap_cmim
w=2.0e-6
l=2.0e-6
m=2
mm_ok=1
spiceprefix=X
}
C {dac_bit.sym} 2100 0 0 0 {name=x1}
C {lab_pin.sym} 2100 -110 0 1 {name=l37 sig_type=std_logic lab=b1}
C {lab_pin.sym} 2020 -30 0 0 {name=l38 sig_type=std_logic lab=vin}
C {lab_pin.sym} 2020 0 0 0 {name=l39 sig_type=std_logic lab=smp}
C {lab_pin.sym} 2020 30 0 0 {name=l40 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 2180 -20 0 1 {name=l41 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 2180 20 0 1 {name=l42 sig_type=std_logic lab=VSS}
C {ipin.sym} 2100 100 0 0 {name=p7 lab=d1}
T {bit 1} 2060 140 0 0 0.35 0.35 {}
C {sg13g2_pr/cap_cmim.sym} 2400 -200 0 0 {name=C0
model=cap_cmim
w=2.0e-6
l=2.0e-6
m=1
mm_ok=1
spiceprefix=X
}
C {dac_bit.sym} 2400 0 0 0 {name=x0}
C {lab_pin.sym} 2400 -110 0 1 {name=l43 sig_type=std_logic lab=b0}
C {lab_pin.sym} 2320 -30 0 0 {name=l44 sig_type=std_logic lab=vin}
C {lab_pin.sym} 2320 0 0 0 {name=l45 sig_type=std_logic lab=smp}
C {lab_pin.sym} 2320 30 0 0 {name=l46 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 2480 -20 0 1 {name=l47 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 2480 20 0 1 {name=l48 sig_type=std_logic lab=VSS}
C {ipin.sym} 2400 100 0 0 {name=p8 lab=d0}
T {bit 0} 2360 140 0 0 0.35 0.35 {}
C {sg13g2_pr/cap_cmim.sym} 2700 -200 0 0 {name=Cx
model=cap_cmim
w=2.0e-6
l=2.0e-6
m=1
mm_ok=1
spiceprefix=X
}
C {dac_bit.sym} 2700 0 0 0 {name=xx}
C {lab_pin.sym} 2700 -110 0 1 {name=l49 sig_type=std_logic lab=bx}
C {lab_pin.sym} 2620 -30 0 0 {name=l50 sig_type=std_logic lab=vin}
C {lab_pin.sym} 2620 0 0 0 {name=l51 sig_type=std_logic lab=smp}
C {lab_pin.sym} 2620 30 0 0 {name=l52 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 2780 -20 0 1 {name=l53 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 2780 20 0 1 {name=l54 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 2700 70 0 1 {name=l55 sig_type=std_logic lab=VSS}
T {extra} 2660 140 0 0 0.35 0.35 {}
C {opin.sym} 2820 -300 0 0 {name=p9 lab=top}
C {tgate.sym} 20 -300 0 0 {name=xtop WN=1u WP=2u}
C {iopin.sym} -140 -300 0 1 {name=p10 lab=vcm}
C {lab_pin.sym} 0 -350 0 0 {name=l56 sig_type=std_logic lab=top_on}
C {lab_pin.sym} 0 -250 0 0 {name=l57 sig_type=std_logic lab=top_on_b}
C {lab_pin.sym} 50 -350 0 1 {name=l58 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 50 -250 0 1 {name=l59 sig_type=std_logic lab=VSS}
T {Matching twin: same size and switch, always holds 0.6 V.} 3060 -440 0 0 0.30 0.30 {}
T {Disturbances hit both comparator inputs equally and cancel.} 3060 -415 0 0 0.30 0.30 {}
C {tgate.sym} 3150 -300 0 0 {name=xmid WN=1u WP=2u}
C {lab_pin.sym} 3080 -300 0 0 {name=l60 sig_type=std_logic lab=vcm}
C {opin.sym} 3700 -300 0 0 {name=p11 lab=mid}
C {lab_pin.sym} 3130 -350 0 0 {name=l61 sig_type=std_logic lab=top_on}
C {lab_pin.sym} 3130 -250 0 0 {name=l62 sig_type=std_logic lab=top_on_b}
C {lab_pin.sym} 3180 -350 0 1 {name=l63 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 3180 -250 0 1 {name=l64 sig_type=std_logic lab=VSS}
C {sg13g2_pr/cap_cmim.sym} 3300 -200 0 0 {name=Cm1
model=cap_cmim
w=2.0e-6
l=2.0e-6
m=128
mm_ok=1
spiceprefix=X
}
C {dac_bit.sym} 3300 0 0 0 {name=xm1}
C {lab_pin.sym} 3300 -110 0 1 {name=l65 sig_type=std_logic lab=bm1}
C {lab_pin.sym} 3220 -30 0 0 {name=l66 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 3220 0 0 0 {name=l67 sig_type=std_logic lab=smp}
C {lab_pin.sym} 3220 30 0 0 {name=l68 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 3380 -20 0 1 {name=l69 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 3380 20 0 1 {name=l70 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 3300 70 0 1 {name=l71 sig_type=std_logic lab=VSS}
T {twin, half 1} 3240 140 0 0 0.35 0.35 {}
C {sg13g2_pr/cap_cmim.sym} 3600 -200 0 0 {name=Cm2
model=cap_cmim
w=2.0e-6
l=2.0e-6
m=128
mm_ok=1
spiceprefix=X
}
C {dac_bit.sym} 3600 0 0 0 {name=xm2}
C {lab_pin.sym} 3600 -110 0 1 {name=l72 sig_type=std_logic lab=bm2}
C {lab_pin.sym} 3520 -30 0 0 {name=l73 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 3520 0 0 0 {name=l74 sig_type=std_logic lab=smp}
C {lab_pin.sym} 3520 30 0 0 {name=l75 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 3680 -20 0 1 {name=l76 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 3680 20 0 1 {name=l77 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 3600 70 0 1 {name=l78 sig_type=std_logic lab=VSS}
T {twin, half 2} 3540 140 0 0 0.35 0.35 {}
C {sample_timing.sym} -60 0 0 0 {name=xt}
C {ipin.sym} -160 0 0 0 {name=p12 lab=sample}
C {lab_pin.sym} -60 -80 0 0 {name=l79 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -60 80 0 0 {name=l80 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 40 -40 0 1 {name=l81 sig_type=std_logic lab=top_on}
C {lab_pin.sym} 40 -20 0 1 {name=l82 sig_type=std_logic lab=top_on_b}
C {lab_pin.sym} 40 20 0 1 {name=l83 sig_type=std_logic lab=smp}
C {lab_pin.sym} 40 40 0 1 {name=l84 sig_type=std_logic lab=smp_b}
C {iopin.sym} -240 100 0 1 {name=p13 lab=vin}
C {iopin.sym} -240 130 0 1 {name=p14 lab=VDD}
C {iopin.sym} -240 160 0 1 {name=p15 lab=VSS}
C {lab_pin.sym} -240 100 0 1 {name=l85 sig_type=std_logic lab=vin}
C {lab_pin.sym} -240 130 0 1 {name=l86 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -240 160 0 1 {name=l87 sig_type=std_logic lab=VSS}
