v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 20 -150 20 -120 {}
N 20 -60 20 -30 {}
N -90 -10 -90 -30 {}
N -90 -30 150 -30 {}
N 150 -30 150 -10 {}
N -90 50 -90 70 {}
N -90 70 150 70 {}
N 150 70 150 50 {}
N 20 70 20 90 {}
N 20 -210 20 -230 {}
N 150 -30 220 -30 {}
T {NOR gate: out is 1 only when a and b are both 0} -240 -290 0 0 0.50 0.50 {}
C {sg13g2_pr/sg13_lv_pmos.sym} 0 -180 0 0 {name=M3
l=0.13u
w=8u
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 0 -90 0 0 {name=M4
l=0.13u
w=8u
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} -110 20 0 0 {name=M1
l=0.13u
w=2u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 170 20 0 1 {name=M2
l=0.13u
w=2u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {iopin.sym} 20 -230 0 0 {name=p1 lab=VDD}
C {iopin.sym} 20 90 0 0 {name=p2 lab=VSS}
C {opin.sym} 220 -30 0 0 {name=p3 lab=out}
C {ipin.sym} -20 -180 0 0 {name=p4 lab=b}
C {ipin.sym} -20 -90 0 0 {name=p5 lab=a}
C {lab_pin.sym} -130 20 0 0 {name=l1 sig_type=std_logic lab=a}
C {lab_pin.sym} 190 20 0 1 {name=l2 sig_type=std_logic lab=b}
C {lab_pin.sym} -90 20 0 1 {name=l3 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 150 20 0 0 {name=l4 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -180 0 1 {name=l5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 20 -90 0 1 {name=l6 sig_type=std_logic lab=VDD}
