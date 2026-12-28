v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -380 0 -340 0 {}
N -220 0 -180 0 {}
N -60 0 -20 0 {}
N 100 0 140 0 {}
N 260 0 300 0 {}
N -540 0 -500 0 {}
N 420 0 480 0 {}
N -360 0 -360 110 {}
N -200 0 -200 150 {}
N 280 0 280 110 {}
T {Sample timing: the top switch opens first, then the bottom switches} -560 -200 0 0 0.50 0.50 {}
T {That order keeps the sampled charge from depending on the input voltage} -560 -160 0 0 0.30 0.30 {}
C {inv.sym} -440 0 0 0 {name=x1 WN=2u WP=4u}
C {lab_pin.sym} -440 -50 0 0 {name=l1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -440 50 0 0 {name=l2 sig_type=std_logic lab=VSS}
C {inv.sym} -280 0 0 0 {name=x2 WN=2u WP=4u}
C {lab_pin.sym} -280 -50 0 0 {name=l3 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -280 50 0 0 {name=l4 sig_type=std_logic lab=VSS}
C {inv.sym} -120 0 0 0 {name=x3 WN=2u WP=4u}
C {lab_pin.sym} -120 -50 0 0 {name=l5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -120 50 0 0 {name=l6 sig_type=std_logic lab=VSS}
C {inv.sym} 40 0 0 0 {name=x4 WN=2u WP=4u}
C {lab_pin.sym} 40 -50 0 0 {name=l7 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 40 50 0 0 {name=l8 sig_type=std_logic lab=VSS}
C {inv.sym} 200 0 0 0 {name=x5 WN=4u WP=8u}
C {lab_pin.sym} 200 -50 0 0 {name=l9 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 200 50 0 0 {name=l10 sig_type=std_logic lab=VSS}
C {inv.sym} 360 0 0 0 {name=x6 WN=4u WP=8u}
C {lab_pin.sym} 360 -50 0 0 {name=l11 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 360 50 0 0 {name=l12 sig_type=std_logic lab=VSS}
C {ipin.sym} -540 0 0 0 {name=p1 lab=sample}
C {opin.sym} 480 0 0 0 {name=p2 lab=smp}
C {opin.sym} -360 110 0 0 {name=p3 lab=top_on_b}
C {opin.sym} -200 150 0 0 {name=p4 lab=top_on}
C {opin.sym} 280 110 0 0 {name=p5 lab=smp_b}
C {iopin.sym} -540 100 0 1 {name=p6 lab=VDD}
C {iopin.sym} -540 130 0 1 {name=p7 lab=VSS}
C {lab_pin.sym} -540 100 0 1 {name=l13 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -540 130 0 1 {name=l14 sig_type=std_logic lab=VSS}
