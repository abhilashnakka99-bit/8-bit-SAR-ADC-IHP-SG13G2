v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -650 -0 -510 -0 {lab=tail}
N -650 -0 -650 100 {lab=tail}
N -790 -0 -650 -0 {lab=tail}
N -790 -90 -790 -60 {lab=dn}
N -510 -90 -510 -60 {lab=dp}
N -790 -190 -790 -150 {lab=outn}
N -510 -190 -510 -150 {lab=outp}
C {sg13g2_pr/sg13_lv_nmos.sym} -810 -30 0 0 {name=M1
l=0.13u
w=4.0u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} -490 -30 0 1 {name=M2
l=0.13u
w=4.0u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} -670 130 0 0 {name=M0
l=0.13u
w=4.0u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {ipin.sym} -830 -30 0 0 {name=p1 lab=vinp}
C {ipin.sym} -470 -30 0 1 {name=p2 lab=vinn
}
C {ipin.sym} -690 130 0 0 {name=p3 lab=clk
}
C {iopin.sym} -650 160 0 1 {name=p4 lab=VSS}
C {lab_pin.sym} -790 -60 0 1 {name=p5 sig_type=std_logic lab=dn}
C {lab_pin.sym} -510 -60 0 1 {name=p6 sig_type=std_logic lab=dp}
C {lab_pin.sym} -630 0 0 1 {name=p7 sig_type=std_logic lab=tail}
C {lab_pin.sym} -790 -30 0 1 {name=p8 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -510 -30 0 0 {name=p9 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -650 130 0 1 {name=p10 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_lv_nmos.sym} -810 -120 0 0 {name=M3
l=0.13u
w=2.0u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} -490 -120 0 1 {name=M4
l=0.13u
w=2.0u
ng=1
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} -810 -220 0 0 {name=M5
l=0.13u
w=4.0u
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} -490 -220 0 1 {name=M6
l=0.13u
w=4.0u
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {opin.sym} -790 -170 0 0 {name=p11 lab=outn}
C {opin.sym} -510 -170 0 0 {name=p12 lab=outp}
C {lab_pin.sym} -830 -120 0 0 {name=p13 sig_type=std_logic lab=outp}
C {lab_pin.sym} -830 -220 0 0 {name=p14 sig_type=std_logic lab=outp}
C {lab_pin.sym} -470 -120 0 1 {name=p15 sig_type=std_logic lab=outn}
C {lab_pin.sym} -470 -220 0 1 {name=p16 sig_type=std_logic lab=outn}
C {iopin.sym} -790 -250 0 0 {name=p17 lab=VDD}
C {lab_pin.sym} -510 -250 0 0 {name=p18 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -790 -220 0 1 {name=p19 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -510 -220 0 0 {name=p20 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -790 -120 0 1 {name=p21 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -510 -120 0 0 {name=p22 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -370 -120 0 0 {name=p23 sig_type=std_logic lab=clk}
C {lab_pin.sym} -220 -120 0 0 {name=p24 sig_type=std_logic lab=clk}
C {lab_pin.sym} -220 0 0 0 {name=p25 sig_type=std_logic lab=clk}
C {lab_pin.sym} -380 0 0 0 {name=p26 sig_type=std_logic lab=clk}
C {lab_pin.sym} -180 -150 0 1 {name=p28 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -340 -30 0 1 {name=p29 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -180 -30 0 1 {name=p30 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -180 -90 0 1 {name=p32 sig_type=std_logic lab=outp}
C {lab_pin.sym} -340 30 0 1 {name=p33 sig_type=std_logic lab=dn}
C {lab_pin.sym} -180 30 0 1 {name=p34 sig_type=std_logic lab=dp}
C {sg13g2_pr/sg13_lv_pmos.sym} -350 -120 0 0 {name=M7
l=0.13u
w=2.0u
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} -200 -120 0 0 {name=M8
l=0.13u
w=2.0u
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} -200 0 0 0 {name=M9
l=0.13u
w=2.0u
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} -360 0 0 0 {name=M10
l=0.13u
w=2.0u
ng=1
m=1
mm_ok=1
model=sg13_lv_pmos
spiceprefix=X
}
C {lab_pin.sym} -330 -150 0 1 {name=p27 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -330 -90 0 1 {name=p31 sig_type=std_logic lab=outn}
C {lab_pin.sym} -330 -120 0 1 {name=p35 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -180 -120 0 1 {name=p36 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -180 0 0 1 {name=p37 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -340 0 0 1 {name=p38 sig_type=std_logic lab=VDD}
