v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Comparator test} -900 -560 0 0 0.8 0.8 {}
T {Each source below drives the net with the same name.} -900 -500 0 0 0.3 0.3 {}
T {Comparator under test} -150 -150 0 0 0.3 0.3 {}
C {comparator.sym} 0 -50 0 0 {name=x1}
C {lab_pin.sym} -150 -80 0 0 {name=l1 sig_type=std_logic lab=vinp}
C {lab_pin.sym} -150 -60 0 0 {name=l2 sig_type=std_logic lab=vinn}
C {lab_pin.sym} -150 -40 0 0 {name=l3 sig_type=std_logic lab=clk}
C {lab_pin.sym} 150 -80 0 1 {name=l4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 150 -60 0 1 {name=l5 sig_type=std_logic lab=outn}
C {lab_pin.sym} 150 -40 0 1 {name=l6 sig_type=std_logic lab=outp}
C {lab_pin.sym} 150 -20 0 1 {name=l7 sig_type=std_logic lab=VSS}
T {Supply} -900 -420 0 0 0.2 0.2 {}
C {vsource.sym} -860 -330 0 0 {name=V1 value="1.2" savecurrent=false}
C {lab_pin.sym} -860 -360 0 0 {name=l8 sig_type=std_logic lab=VDD}
C {gnd.sym} -860 -300 0 0 {name=gV1 lab=GND}
T {Ground} -700 -420 0 0 0.2 0.2 {}
C {vsource.sym} -660 -330 0 0 {name=V2 value="0" savecurrent=false}
C {lab_pin.sym} -660 -360 0 0 {name=l9 sig_type=std_logic lab=VSS}
C {gnd.sym} -660 -300 0 0 {name=gV2 lab=GND}
T {10 MHz clock} -500 -420 0 0 0.2 0.2 {}
C {vsource.sym} -460 -330 0 0 {name=V3 value="pulse(0 1.2 50n 100p 100p 49.9n 100n)" savecurrent=false}
C {lab_pin.sym} -460 -360 0 0 {name=l10 sig_type=std_logic lab=clk}
C {gnd.sym} -460 -300 0 0 {name=gV3 lab=GND}
T {Input being measured} -40 -420 0 0 0.2 0.2 {}
C {vsource.sym} 0 -330 0 0 {name=V4 value="pwl(0 0.8 110n 0.8 110.1n 0.75 210n 0.75 210.1n 0.7773 310n 0.7773 310.1n 0.7727)" savecurrent=false}
C {lab_pin.sym} 0 -360 0 0 {name=l11 sig_type=std_logic lab=vinp}
C {gnd.sym} 0 -300 0 0 {name=gV4 lab=GND}
T {DAC guess} 860 -420 0 0 0.2 0.2 {}
C {vsource.sym} 900 -330 0 0 {name=V5 value="pwl(0 0.75 110n 0.75 110.1n 0.8 210n 0.8 210.1n 0.775)" savecurrent=false}
C {lab_pin.sym} 900 -360 0 0 {name=l12 sig_type=std_logic lab=vinn}
C {gnd.sym} 900 -300 0 0 {name=gV5 lab=GND}
T {Load on each output} 330 -150 0 0 0.3 0.3 {}
C {capa.sym} 380 -60 0 0 {name=C1 m=1 value=10f footprint=1206 device="ceramic capacitor"}
C {lab_pin.sym} 380 -90 0 0 {name=l13 sig_type=std_logic lab=outp}
C {gnd.sym} 380 -30 0 0 {name=gC1 lab=GND}
C {capa.sym} 560 -60 0 0 {name=C2 m=1 value=10f footprint=1206 device="ceramic capacitor"}
C {lab_pin.sym} 560 -90 0 0 {name=l14 sig_type=std_logic lab=outn}
C {gnd.sym} 560 -30 0 0 {name=gC2 lab=GND}
C {code_shown.sym} -900 80 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value="
.lib cornerMOSlv.lib mos_tt
"}
C {code_shown.sym} -900 180 0 0 {name=TEST only_toplevel=true
value="
.temp 27
.option reltol=1e-4
.control
save all
tran 20p 410n
meas tran p1 find v(outp) at=99n
meas tran n1 find v(outn) at=99n
meas tran p2 find v(outp) at=199n
meas tran n2 find v(outn) at=199n
meas tran p3 find v(outp) at=299n
meas tran n3 find v(outn) at=299n
meas tran p4 find v(outp) at=399n
meas tran n4 find v(outn) at=399n
let ok1 = (p1 gt 1.1)*(n1 lt 0.1)*(p2 lt 0.1)*(n2 gt 1.1)
let ok2 = (p3 gt 1.1)*(n3 lt 0.1)*(p4 lt 0.1)*(n4 gt 1.1)
let ok = ok1*ok2
echo ----------------------------------------------
echo Test 1  vinp 50 mV higher   want outp high   outp = $&p1
echo Test 2  vinp 50 mV lower    want outp low    outp = $&p2
echo Test 3  vinp 2.3 mV higher  want outp high   outp = $&p3
echo Test 4  vinp 2.3 mV lower   want outp low    outp = $&p4
if ok gt 0
echo PASS: all 4 decisions are correct
else
echo FAIL: at least one decision is wrong
end
echo ----------------------------------------------
plot v(outp) v(outn)+1.5 v(clk)+3 title Outputs_and_clock
plot v(vinp) v(vinn) ylimit 0.7 0.85 title Inputs
.endc
"}
