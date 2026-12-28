v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -260 -100 -100 -100 {}
N -260 -80 -100 -80 {}
N 100 -100 210 -100 {}
N 510 -100 570 -100 {}
N 510 -80 570 -80 {}
N 750 -100 860 -100 {}
N 800 60 860 60 {}
N 800 80 860 80 {}
N 800 100 860 100 {}
N 1060 60 1120 60 {}
N 1060 80 1120 80 {}
N 1060 100 1120 100 {}
N 1060 120 1120 120 {}
N 1060 140 1120 140 {}
N 1060 160 1120 160 {}
N 1060 180 1120 180 {}
N 1060 200 1120 200 {}
N 1060 220 1120 220 {}
T {8-bit SAR ADC} -420 -420 0 0 0.90 0.90 {}
T {Each loop: DAC makes the guess, comparator checks it, SAR logic picks the next guess} -420 -355 0 0 0.40 0.40 {}
T {1. Sample and DAC} -90 -170 0 0 0.35 0.35 {}
T {2. Comparator} 230 -220 0 0 0.35 0.35 {}
T {3. Answer latch} 590 -220 0 0 0.35 0.35 {}
T {4. SAR logic (Verilog)} 880 -220 0 0 0.35 0.35 {}
T {Comparator clock: decides while clk is low} 200 150 0 0 0.30 0.30 {}
C {cdac.sym} 0 0 0 0 {name=x1}
C {comparator.sym} 360 -90 0 0 {name=x2}
C {answer_latch.sym} 660 -90 0 0 {name=x3}
C {sar_logic.sym} 960 60 0 0 {name=x4}
C {inv.sym} 320 240 0 0 {name=x5 WN=4u WP=8u}
C {ipin.sym} -260 -100 0 0 {name=p1 lab=vin}
C {ipin.sym} -260 -80 0 0 {name=p2 lab=vcm}
C {lab_pin.sym} -100 -60 0 0 {name=l1 sig_type=std_logic lab=sample}
C {lab_pin.sym} -100 -40 0 0 {name=l2 sig_type=std_logic lab=dac7}
C {lab_pin.sym} -100 -20 0 0 {name=l3 sig_type=std_logic lab=dac6}
C {lab_pin.sym} -100 0 0 0 {name=l4 sig_type=std_logic lab=dac5}
C {lab_pin.sym} -100 20 0 0 {name=l5 sig_type=std_logic lab=dac4}
C {lab_pin.sym} -100 40 0 0 {name=l6 sig_type=std_logic lab=dac3}
C {lab_pin.sym} -100 60 0 0 {name=l7 sig_type=std_logic lab=dac2}
C {lab_pin.sym} -100 80 0 0 {name=l8 sig_type=std_logic lab=dac1}
C {lab_pin.sym} -100 100 0 0 {name=l9 sig_type=std_logic lab=dac0}
C {lab_pin.sym} 150 -100 0 1 {name=l10 sig_type=std_logic lab=top}
C {lab_pin.sym} 100 -60 0 1 {name=l11 sig_type=std_logic lab=mid}
C {lab_pin.sym} 210 -120 0 0 {name=l12 sig_type=std_logic lab=mid}
C {lab_pin.sym} 210 -80 0 0 {name=l13 sig_type=std_logic lab=clk_cmp}
C {lab_pin.sym} 510 -120 0 1 {name=l14 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 510 -60 0 1 {name=l15 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 660 -150 0 1 {name=l16 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 660 -30 0 1 {name=l17 sig_type=std_logic lab=VSS}
C {noconn.sym} 750 -80 0 0 {name=l900}
C {lab_pin.sym} 800 -100 0 1 {name=l18 sig_type=std_logic lab=comp}
C {lab_pin.sym} 100 80 0 1 {name=l19 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 100 100 0 1 {name=l20 sig_type=std_logic lab=VSS}
C {ipin.sym} 800 60 0 0 {name=p3 lab=clk}
C {ipin.sym} 800 80 0 0 {name=p4 lab=rst_n}
C {ipin.sym} 800 100 0 0 {name=p5 lab=start}
C {lab_pin.sym} 1060 -140 0 1 {name=l21 sig_type=std_logic lab=sample}
C {lab_pin.sym} 1060 -120 0 1 {name=l22 sig_type=std_logic lab=dac7}
C {lab_pin.sym} 1060 -100 0 1 {name=l23 sig_type=std_logic lab=dac6}
C {lab_pin.sym} 1060 -80 0 1 {name=l24 sig_type=std_logic lab=dac5}
C {lab_pin.sym} 1060 -60 0 1 {name=l25 sig_type=std_logic lab=dac4}
C {lab_pin.sym} 1060 -40 0 1 {name=l26 sig_type=std_logic lab=dac3}
C {lab_pin.sym} 1060 -20 0 1 {name=l27 sig_type=std_logic lab=dac2}
C {lab_pin.sym} 1060 0 0 1 {name=l28 sig_type=std_logic lab=dac1}
C {lab_pin.sym} 1060 20 0 1 {name=l29 sig_type=std_logic lab=dac0}
C {opin.sym} 1120 60 0 0 {name=p6 lab=dout7}
C {opin.sym} 1120 80 0 0 {name=p7 lab=dout6}
C {opin.sym} 1120 100 0 0 {name=p8 lab=dout5}
C {opin.sym} 1120 120 0 0 {name=p9 lab=dout4}
C {opin.sym} 1120 140 0 0 {name=p10 lab=dout3}
C {opin.sym} 1120 160 0 0 {name=p11 lab=dout2}
C {opin.sym} 1120 180 0 0 {name=p12 lab=dout1}
C {opin.sym} 1120 200 0 0 {name=p13 lab=dout0}
C {opin.sym} 1120 220 0 0 {name=p14 lab=done}
C {lab_pin.sym} 260 240 0 0 {name=l30 sig_type=std_logic lab=clk}
C {lab_pin.sym} 380 240 0 1 {name=l31 sig_type=std_logic lab=clk_cmp}
C {lab_pin.sym} 320 190 0 1 {name=l32 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 320 290 0 1 {name=l33 sig_type=std_logic lab=VSS}
C {iopin.sym} -260 220 0 1 {name=p15 lab=VDD}
C {iopin.sym} -260 250 0 1 {name=p16 lab=VSS}
C {lab_pin.sym} -260 220 0 1 {name=l34 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -260 250 0 1 {name=l35 sig_type=std_logic lab=VSS}
