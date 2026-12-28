v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -260 -80 -340 -80 {}
N -260 100 -340 100 {}
N -140 -80 20 -80 {}
N -140 100 20 100 {}
N 140 -60 240 -60 {}
N 140 120 240 120 {}
T {Answer latch: keeps the comparator's last answer while the comparator resets} -460 -270 0 0 0.45 0.45 {}
T {outn falls: comp = 1.   outp falls: comp = 0.   Both high: comp stays the same} -460 -230 0 0 0.30 0.30 {}
T {The two inverters load the comparator equally, so neither side is favoured} -460 -200 0 0 0.30 0.30 {}
C {inv.sym} -200 -80 0 0 {name=x1 WN=2u WP=4u}
C {inv.sym} -200 100 0 0 {name=x2 WN=2u WP=4u}
C {nor2.sym} 80 -60 0 0 {name=x4}
C {nor2.sym} 80 120 0 0 {name=x3}
C {ipin.sym} -340 -80 0 0 {name=p1 lab=outn}
C {ipin.sym} -340 100 0 0 {name=p2 lab=outp}
C {opin.sym} 240 -60 0 0 {name=p3 lab=comp_b}
C {opin.sym} 240 120 0 0 {name=p4 lab=comp}
C {lab_pin.sym} -100 -80 0 1 {name=l1 sig_type=std_logic lab=set}
C {lab_pin.sym} -100 100 0 1 {name=l2 sig_type=std_logic lab=clear}
C {lab_pin.sym} 20 -40 0 0 {name=l3 sig_type=std_logic lab=comp}
C {lab_pin.sym} 20 140 0 0 {name=l4 sig_type=std_logic lab=comp_b}
C {lab_pin.sym} -200 -130 0 0 {name=l5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -200 -30 0 0 {name=l6 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -200 50 0 0 {name=l7 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -200 150 0 0 {name=l8 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 80 -120 0 0 {name=l9 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 80 0 0 0 {name=l10 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 80 60 0 0 {name=l11 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 80 180 0 0 {name=l12 sig_type=std_logic lab=VSS}
C {iopin.sym} -420 0 0 1 {name=p5 lab=VDD}
C {iopin.sym} -420 30 0 1 {name=p6 lab=VSS}
C {lab_pin.sym} -420 0 0 1 {name=l13 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -420 30 0 1 {name=l14 sig_type=std_logic lab=VSS}
