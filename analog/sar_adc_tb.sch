v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Full ADC test} -900 -620 0 0 0.80 0.80 {}
T {One conversion every 1 us (1 MS/s), 8 different input voltages} -900 -560 0 0 0.35 0.35 {}
C {sar_adc.sym} 100 -150 0 0 {name=x1}
C {lab_pin.sym} -10 -230 0 0 {name=l1 sig_type=std_logic lab=vin}
C {lab_pin.sym} -10 -200 0 0 {name=l2 sig_type=std_logic lab=vcm}
C {lab_pin.sym} -10 -170 0 0 {name=l3 sig_type=std_logic lab=clk}
C {lab_pin.sym} -10 -140 0 0 {name=l4 sig_type=std_logic lab=rst_n}
C {lab_pin.sym} -10 -110 0 0 {name=l5 sig_type=std_logic lab=start}
C {lab_pin.sym} 210 -250 0 1 {name=l6 sig_type=std_logic lab=dout7}
C {lab_pin.sym} 210 -230 0 1 {name=l7 sig_type=std_logic lab=dout6}
C {lab_pin.sym} 210 -210 0 1 {name=l8 sig_type=std_logic lab=dout5}
C {lab_pin.sym} 210 -190 0 1 {name=l9 sig_type=std_logic lab=dout4}
C {lab_pin.sym} 210 -170 0 1 {name=l10 sig_type=std_logic lab=dout3}
C {lab_pin.sym} 210 -150 0 1 {name=l11 sig_type=std_logic lab=dout2}
C {lab_pin.sym} 210 -130 0 1 {name=l12 sig_type=std_logic lab=dout1}
C {lab_pin.sym} 210 -110 0 1 {name=l13 sig_type=std_logic lab=dout0}
C {lab_pin.sym} 210 -90 0 1 {name=l14 sig_type=std_logic lab=done}
C {lab_pin.sym} 100 -290 0 1 {name=l15 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 100 -10 0 1 {name=l16 sig_type=std_logic lab=VSS}
T {Supply and reference} -890 -530 0 0 0.25 0.25 {}
C {vsource.sym} -860 -440 0 0 {name=V1 value="1.2" savecurrent=false}
C {lab_pin.sym} -860 -470 0 0 {name=l17 sig_type=std_logic lab=VDD}
C {gnd.sym} -860 -410 0 0 {name=l18 lab=GND}
T {Ground} -590 -530 0 0 0.25 0.25 {}
C {vsource.sym} -560 -440 0 0 {name=V2 value="0" savecurrent=false}
C {lab_pin.sym} -560 -470 0 0 {name=l19 sig_type=std_logic lab=VSS}
C {gnd.sym} -560 -410 0 0 {name=l20 lab=GND}
T {Middle voltage} -290 -530 0 0 0.25 0.25 {}
C {vsource.sym} -260 -440 0 0 {name=V3 value="0.6" savecurrent=false}
C {lab_pin.sym} -260 -470 0 0 {name=l21 sig_type=std_logic lab=vcm}
C {gnd.sym} -260 -410 0 0 {name=l22 lab=GND}
T {10 MHz clock} -890 -350 0 0 0.25 0.25 {}
C {vsource.sym} -860 -260 0 0 {name=V4 value="pulse(0 1.2 50n 100p 100p 49.9n 100n)" savecurrent=false}
C {lab_pin.sym} -860 -290 0 0 {name=l23 sig_type=std_logic lab=clk}
C {gnd.sym} -860 -230 0 0 {name=l24 lab=GND}
T {Reset, then run} -590 -350 0 0 0.25 0.25 {}
C {vsource.sym} -560 -260 0 0 {name=V5 value="pwl(0 0 120n 0 120.1n 1.2)" savecurrent=false}
C {lab_pin.sym} -560 -290 0 0 {name=l25 sig_type=std_logic lab=rst_n}
C {gnd.sym} -560 -230 0 0 {name=l26 lab=GND}
T {Start, once per 1 us} -290 -350 0 0 0.25 0.25 {}
C {vsource.sym} -260 -260 0 0 {name=V6 value="pulse(0 1.2 320n 1n 1n 98n 1000n)" savecurrent=false}
C {lab_pin.sym} -260 -290 0 0 {name=l27 sig_type=std_logic lab=start}
C {gnd.sym} -260 -230 0 0 {name=l28 lab=GND}
T {Input: a new voltage for each conversion} -890 100 0 0 0.25 0.25 {}
C {vsource.sym} -860 190 0 0 {name=V7 value="pwl(0 0.8 1200n 0.8 1201n 0.002344 2200n 0.002344 2201n 0.100781 3200n 0.100781 3201n 0.400781 4200n 0.400781 4201n 0.597656 5200n 0.597656 5201n 0.602344 6200n 0.602344 6201n 1.000781 7200n 1.000781 7201n 1.197656)" savecurrent=false}
C {lab_pin.sym} -860 160 0 0 {name=l29 sig_type=std_logic lab=vin}
C {gnd.sym} -860 220 0 0 {name=l30 lab=GND}
C {code_shown.sym} 420 -560 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value="
.lib cornerMOSlv.lib mos_tt
.lib cornerCAP.lib cap_typ
.include [file normalize [file dirname [xschem get schname]]/../rtl/sar_logic.xspice]
"}
C {code_shown.sym} 420 -420 0 0 {name=TEST only_toplevel=true
value="
.temp 27
.control
save all v(x1.top) v(x1.comp)
tran 0.5n 8.4u
let code = 128*(v(dout7) gt 0.6) + 64*(v(dout6) gt 0.6) + 32*(v(dout5) gt 0.6)
let code = code + 16*(v(dout4) gt 0.6) + 8*(v(dout3) gt 0.6) + 4*(v(dout2) gt 0.6)
let code = code + 2*(v(dout1) gt 0.6) + (v(dout0) gt 0.6)
meas tran c0 find code at=1250n
meas tran c1 find code at=2250n
meas tran c2 find code at=3250n
meas tran c3 find code at=4250n
meas tran c4 find code at=5250n
meas tran c5 find code at=6250n
meas tran c6 find code at=7250n
meas tran c7 find code at=8250n
meas tran d0 find v(done) at=1200n
meas tran d1 find v(done) at=2200n
meas tran d2 find v(done) at=3200n
meas tran d3 find v(done) at=4200n
meas tran d4 find v(done) at=5200n
meas tran d5 find v(done) at=6200n
meas tran d6 find v(done) at=7200n
meas tran d7 find v(done) at=8200n
meas tran dz find v(done) at=1300n
echo ----------------------------------------------
echo Input 0.8000 V   want 170   got $&c0
echo Input 0.0023 V   want   0   got $&c1
echo Input 0.1008 V   want  21   got $&c2
echo Input 0.4008 V   want  85   got $&c3
echo Input 0.5977 V   want 127   got $&c4
echo Input 0.6023 V   want 128   got $&c5
echo Input 1.0008 V   want 213   got $&c6
echo Input 1.1977 V   want 255   got $&c7
let bad = 0
let bad = bad + (d0 lt 1.0)
let bad = bad + (d1 lt 1.0)
let bad = bad + (d2 lt 1.0)
let bad = bad + (d3 lt 1.0)
let bad = bad + (d4 lt 1.0)
let bad = bad + (d5 lt 1.0)
let bad = bad + (d6 lt 1.0)
let bad = bad + (d7 lt 1.0)
let bad = bad + (dz gt 0.2)
let bad = bad + (abs(c0 - 170) gt 0.5)
let bad = bad + (abs(c1 - 0) gt 0.5)
let bad = bad + (abs(c2 - 21) gt 0.5)
let bad = bad + (abs(c3 - 85) gt 0.5)
let bad = bad + (abs(c4 - 127) gt 0.5)
let bad = bad + (abs(c5 - 128) gt 0.5)
let bad = bad + (abs(c6 - 213) gt 0.5)
let bad = bad + (abs(c7 - 255) gt 0.5)
if bad gt 0
echo FAIL: a code is wrong or done is missing
else
echo PASS: all 8 codes are correct and done works
end
echo ----------------------------------------------
plot v(x1.top) v(vcm) v(done)+1.5 xlimit 200n 1400n title First_conversion
plot code title Output_code
.endc
"}
