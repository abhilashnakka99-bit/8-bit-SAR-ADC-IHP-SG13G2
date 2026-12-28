v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -90 -30 -90 -70 {}
N -90 -70 130 -70 {}
N 130 -70 130 -30 {}
N -90 30 -90 70 {}
N -90 70 130 70 {}
N 130 70 130 30 {}
N 20 -70 20 -100 {}
N 20 70 20 100 {}
T {Transmission gate (two-way switch)} -240 -200 0 0 0.60 0.60 {}
T {on = 1 and on_b = 0 connects a to b} -240 -160 0 0 0.30 0.30 {}
C {sg13g2_pr/sg13_lv_nmos.sym} -110 0 0 0 {name=M1
l=0.13u
w=WN
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 150 0 0 1 {name=M2
l=0.13u
w=WP
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {iopin.sym} 20 -100 0 0 {name=p1 lab=a}
C {iopin.sym} 20 100 0 0 {name=p2 lab=b}
C {ipin.sym} -130 0 0 0 {name=p3 lab=on}
C {ipin.sym} 170 0 0 1 {name=p4 lab=on_b}
C {lab_pin.sym} -90 0 0 1 {name=l1 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 130 0 0 0 {name=l2 sig_type=std_logic lab=VDD}
C {iopin.sym} -240 -100 0 1 {name=p5 lab=VDD}
C {iopin.sym} -240 -70 0 1 {name=p6 lab=VSS}
C {lab_pin.sym} -240 -100 0 1 {name=l3 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -240 -70 0 1 {name=l4 sig_type=std_logic lab=VSS}
