v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -240 0 -200 0 {}
N -80 0 -10 0 {}
N 130 0 200 0 {}
N 200 0 200 -140 {}
N 200 -140 130 -140 {}
N 200 -70 260 -70 {}
N -10 -140 -420 -140 {}
N -360 0 -420 0 {}
T {One bit of the DAC: picks what the capacitor's bottom plate connects to} -520 -310 0 0 0.50 0.50 {}
T {Sampling (smp = 1): bot = vin.   Converting (smp = 0): bot = 1.2 V if d = 1, 0 V if d = 0} -520 -265 0 0 0.30 0.30 {}
C {inv.sym} -300 0 0 0 {name=x1 WN=2u WP=4u}
C {inv.sym} -140 0 0 0 {name=x2 WN=4u WP=8u}
C {tgate.sym} 60 0 0 0 {name=x3 WN=4u WP=8u}
C {tgate.sym} 60 -140 0 0 {name=x4 WN=4u WP=8u}
C {ipin.sym} -420 0 0 0 {name=p1 lab=d}
C {iopin.sym} -420 -140 0 1 {name=p2 lab=vin}
C {iopin.sym} 260 -70 0 0 {name=p3 lab=bot}
C {lab_pin.sym} -300 -50 0 0 {name=l1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -300 50 0 0 {name=l2 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -140 -50 0 0 {name=l3 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -140 50 0 0 {name=l4 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 40 -50 0 0 {name=l5 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 40 50 0 0 {name=l6 sig_type=std_logic lab=smp}
C {lab_pin.sym} 90 -50 0 1 {name=l7 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 90 50 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 40 -190 0 0 {name=l9 sig_type=std_logic lab=smp}
C {lab_pin.sym} 40 -90 0 0 {name=l10 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} 90 -190 0 1 {name=l11 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 90 -90 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -45 0 0 0 {name=l13 sig_type=std_logic lab=drv}
C {ipin.sym} -420 100 0 0 {name=p4 lab=smp}
C {ipin.sym} -420 130 0 0 {name=p5 lab=smp_b}
C {iopin.sym} -300 100 0 0 {name=p6 lab=VDD}
C {iopin.sym} -300 130 0 0 {name=p7 lab=VSS}
C {lab_pin.sym} -420 100 0 1 {name=l14 sig_type=std_logic lab=smp}
C {lab_pin.sym} -420 130 0 1 {name=l15 sig_type=std_logic lab=smp_b}
C {lab_pin.sym} -300 100 0 0 {name=l16 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -300 130 0 0 {name=l17 sig_type=std_logic lab=VSS}
