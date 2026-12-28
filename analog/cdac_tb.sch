v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Capacitor DAC test} -900 -620 0 0 0.80 0.80 {}
T {Samples 0.8 V, then steps through the same 8 guesses as the SAR table} -900 -560 0 0 0.35 0.35 {}
C {cdac.sym} 0 -120 0 0 {name=x1}
C {lab_pin.sym} -100 -220 0 0 {name=l1 sig_type=std_logic lab=vin}
C {lab_pin.sym} -100 -200 0 0 {name=l2 sig_type=std_logic lab=vcm}
C {lab_pin.sym} -100 -180 0 0 {name=l3 sig_type=std_logic lab=sample}
C {lab_pin.sym} -100 -160 0 0 {name=l4 sig_type=std_logic lab=d7}
C {lab_pin.sym} -100 -140 0 0 {name=l5 sig_type=std_logic lab=d6}
C {lab_pin.sym} -100 -120 0 0 {name=l6 sig_type=std_logic lab=d5}
C {lab_pin.sym} -100 -100 0 0 {name=l7 sig_type=std_logic lab=d4}
C {lab_pin.sym} -100 -80 0 0 {name=l8 sig_type=std_logic lab=d3}
C {lab_pin.sym} -100 -60 0 0 {name=l9 sig_type=std_logic lab=d2}
C {lab_pin.sym} -100 -40 0 0 {name=l10 sig_type=std_logic lab=d1}
C {lab_pin.sym} -100 -20 0 0 {name=l11 sig_type=std_logic lab=d0}
C {lab_pin.sym} 100 -220 0 1 {name=l12 sig_type=std_logic lab=top}
C {lab_pin.sym} 100 -180 0 1 {name=l13 sig_type=std_logic lab=mid}
C {lab_pin.sym} 100 -40 0 1 {name=l14 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 100 -20 0 1 {name=l15 sig_type=std_logic lab=VSS}
T {Supply and reference} -890 -530 0 0 0.25 0.25 {}
C {vsource.sym} -860 -440 0 0 {name=V1 value="1.2" savecurrent=false}
C {lab_pin.sym} -860 -470 0 0 {name=l16 sig_type=std_logic lab=VDD}
C {gnd.sym} -860 -410 0 0 {name=l17 lab=GND}
T {Ground} -630 -530 0 0 0.25 0.25 {}
C {vsource.sym} -600 -440 0 0 {name=V2 value="0" savecurrent=false}
C {lab_pin.sym} -600 -470 0 0 {name=l18 sig_type=std_logic lab=VSS}
C {gnd.sym} -600 -410 0 0 {name=l19 lab=GND}
T {Middle voltage} -370 -530 0 0 0.25 0.25 {}
C {vsource.sym} -340 -440 0 0 {name=V3 value="0.6" savecurrent=false}
C {lab_pin.sym} -340 -470 0 0 {name=l20 sig_type=std_logic lab=vcm}
C {gnd.sym} -340 -410 0 0 {name=l21 lab=GND}
T {Input} -110 -530 0 0 0.25 0.25 {}
C {vsource.sym} -80 -440 0 0 {name=V4 value="0.8" savecurrent=false}
C {lab_pin.sym} -80 -470 0 0 {name=l22 sig_type=std_logic lab=vin}
C {gnd.sym} -80 -410 0 0 {name=l23 lab=GND}
T {Sample, then hold} 150 -530 0 0 0.25 0.25 {}
C {vsource.sym} 180 -440 0 0 {name=V5 value="pwl(0 1.2 300n 1.2 300.1n 0)" savecurrent=false}
C {lab_pin.sym} 180 -470 0 0 {name=l24 sig_type=std_logic lab=sample}
C {gnd.sym} 180 -410 0 0 {name=l25 lab=GND}
T {bit 7} -890 -330 0 0 0.25 0.25 {}
C {vsource.sym} -860 -240 0 0 {name=V6 value="pwl(0 0 300n 0.0 300.1n 1.2)" savecurrent=false}
C {lab_pin.sym} -860 -270 0 0 {name=l26 sig_type=std_logic lab=d7}
C {gnd.sym} -860 -210 0 0 {name=l27 lab=GND}
T {bit 6} -890 -160 0 0 0.25 0.25 {}
C {vsource.sym} -860 -70 0 0 {name=V7 value="pwl(0 0 400n 0.0 400.1n 1.2 500n 1.2 500.1n 0.0)" savecurrent=false}
C {lab_pin.sym} -860 -100 0 0 {name=l28 sig_type=std_logic lab=d6}
C {gnd.sym} -860 -40 0 0 {name=l29 lab=GND}
T {bit 5} -890 10 0 0 0.25 0.25 {}
C {vsource.sym} -860 100 0 0 {name=V8 value="pwl(0 0 500n 0.0 500.1n 1.2)" savecurrent=false}
C {lab_pin.sym} -860 70 0 0 {name=l30 sig_type=std_logic lab=d5}
C {gnd.sym} -860 130 0 0 {name=l31 lab=GND}
T {bit 4} -890 180 0 0 0.25 0.25 {}
C {vsource.sym} -860 270 0 0 {name=V9 value="pwl(0 0 600n 0.0 600.1n 1.2 700n 1.2 700.1n 0.0)" savecurrent=false}
C {lab_pin.sym} -860 240 0 0 {name=l32 sig_type=std_logic lab=d4}
C {gnd.sym} -860 300 0 0 {name=l33 lab=GND}
T {bit 3} -590 -330 0 0 0.25 0.25 {}
C {vsource.sym} -560 -240 0 0 {name=V10 value="pwl(0 0 700n 0.0 700.1n 1.2)" savecurrent=false}
C {lab_pin.sym} -560 -270 0 0 {name=l34 sig_type=std_logic lab=d3}
C {gnd.sym} -560 -210 0 0 {name=l35 lab=GND}
T {bit 2} -590 -160 0 0 0.25 0.25 {}
C {vsource.sym} -560 -70 0 0 {name=V11 value="pwl(0 0 800n 0.0 800.1n 1.2 900n 1.2 900.1n 0.0)" savecurrent=false}
C {lab_pin.sym} -560 -100 0 0 {name=l36 sig_type=std_logic lab=d2}
C {gnd.sym} -560 -40 0 0 {name=l37 lab=GND}
T {bit 1} -590 10 0 0 0.25 0.25 {}
C {vsource.sym} -560 100 0 0 {name=V12 value="pwl(0 0 900n 0.0 900.1n 1.2)" savecurrent=false}
C {lab_pin.sym} -560 70 0 0 {name=l38 sig_type=std_logic lab=d1}
C {gnd.sym} -560 130 0 0 {name=l39 lab=GND}
T {bit 0} -590 180 0 0 0.25 0.25 {}
C {vsource.sym} -560 270 0 0 {name=V13 value="pwl(0 0 1000n 0.0 1000.1n 1.2)" savecurrent=false}
C {lab_pin.sym} -560 240 0 0 {name=l40 sig_type=std_logic lab=d0}
C {gnd.sym} -560 300 0 0 {name=l41 lab=GND}
C {code_shown.sym} 300 -240 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value="
.lib cornerMOSlv.lib mos_tt
.lib cornerCAP.lib cap_typ
"}
C {code_shown.sym} 300 -120 0 0 {name=TEST only_toplevel=true
value="
.temp 27
.control
save all
tran 0.2n 1100n
meas tran t0 find v(top) at=395n
let g0 = t0 - 0.6 + 0.8
meas tran t1 find v(top) at=495n
let g1 = t1 - 0.6 + 0.8
meas tran t2 find v(top) at=595n
let g2 = t2 - 0.6 + 0.8
meas tran t3 find v(top) at=695n
let g3 = t3 - 0.6 + 0.8
meas tran t4 find v(top) at=795n
let g4 = t4 - 0.6 + 0.8
meas tran t5 find v(top) at=895n
let g5 = t5 - 0.6 + 0.8
meas tran t6 find v(top) at=995n
let g6 = t6 - 0.6 + 0.8
meas tran t7 find v(top) at=1095n
let g7 = t7 - 0.6 + 0.8
echo ----------------------------------------------
echo DAC voltage recovered from the top plate
echo Code 10000000  want 0.6000 V   got $&g0
echo Code 11000000  want 0.9000 V   got $&g1
echo Code 10100000  want 0.7500 V   got $&g2
echo Code 10110000  want 0.8250 V   got $&g3
echo Code 10101000  want 0.7875 V   got $&g4
echo Code 10101100  want 0.8063 V   got $&g5
echo Code 10101010  want 0.7969 V   got $&g6
echo Code 10101011  want 0.8016 V   got $&g7
let bad = (abs(g0-0.600000) gt 0.0023) + (abs(g1-0.900000) gt 0.0023) + (abs(g2-0.750000) gt 0.0023) + (abs(g3-0.825000) gt 0.0023)
let bad = bad + (abs(g4-0.787500) gt 0.0023) + (abs(g5-0.806250) gt 0.0023) + (abs(g6-0.796875) gt 0.0023) + (abs(g7-0.801562) gt 0.0023)
if bad gt 0
echo FAIL: at least one step is off by more than half an LSB
else
echo PASS: all 8 steps are within half an LSB
end
echo ----------------------------------------------
plot v(top) v(mid) title DAC_top_plate
.endc
"}
