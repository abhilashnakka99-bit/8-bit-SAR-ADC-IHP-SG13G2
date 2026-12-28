v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 20 -30 20 10 {}
N -20 -60 -60 -60 {}
N -60 -60 -60 40 {}
N -60 40 -20 40 {}
N 20 -10 80 -10 {}
N -60 -10 -100 -10 {}
N 20 -90 20 -110 {}
N 20 70 20 90 {}
T {Inverter} -200 -200 0 0 0.60 0.60 {}
C {sg13g2_pr/sg13_lv_pmos.sym} 0 -60 0 0 {name=M2
l=0.13u
w=WP
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 0 40 0 0 {name=M1
l=0.13u
w=WN
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {ipin.sym} -100 -10 0 0 {name=p1 lab=in}
C {opin.sym} 80 -10 0 0 {name=p2 lab=out}
C {iopin.sym} 20 -110 0 0 {name=p3 lab=VDD}
C {iopin.sym} 20 90 0 0 {name=p4 lab=VSS}
C {lab_pin.sym} 20 -60 0 1 {name=l1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 20 40 0 1 {name=l2 sig_type=std_logic lab=VSS}
