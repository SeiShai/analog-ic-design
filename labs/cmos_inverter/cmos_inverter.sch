v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
P 4 1 -80 -80 {}
N -100 -150 -100 -130 {lab=OUT}
N -160 -180 -140 -180 {lab=IN}
N -190 -180 -190 -160 {lab=IN}
N -100 -130 -100 -110 {lab=OUT}
N -190 -100 -190 -30 {lab=0}
N -160 -80 -140 -80 {lab=IN}
N -160 -180 -160 -80 {lab=IN}
N -190 -180 -160 -180 {lab=IN}
N -100 -50 -100 -30 {lab=0}
N -190 -30 -100 -30 {lab=0}
N -100 -260 -100 -210 {lab=VDD}
N -30 -260 40 -260 {lab=VDD}
N 40 -260 40 -210 {lab=VDD}
N -100 -180 -30 -180 {lab=VDD}
N -30 -260 -30 -180 {lab=VDD}
N -100 -260 -30 -260 {lab=VDD}
N 40 -150 40 -30 {lab=0}
N -100 -80 -30 -80 {lab=0}
N -30 -80 -30 -30 {lab=0}
N -100 -30 -30 -30 {lab=0}
N -100 -130 20 -130 {lab=OUT}
N -30 -30 40 -30 {lab=0}
C {sg13g2_pr/sg13_lv_pmos.sym} -120 -180 0 0 {name=M2
l=0.13u
w=2.6u
ng=1
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {vsource.sym} 40 -180 0 0 {name=Vdd value=1.5 savecurrent=false}
C {vsource.sym} -190 -130 0 0 {name=Vin value="PULSE(0 1.5 0 10p 10p 1n 2n)" savecurrent=false}
C {lab_pin.sym} -30 -260 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -190 -180 0 0 {name=p2 sig_type=std_logic lab=IN}
C {lab_pin.sym} 20 -130 1 0 {name=p3 sig_type=std_logic lab=OUT}
C {gnd.sym} 40 -30 0 0 {name=l1 lab=0}
C {sg13g2_pr/sg13_lv_nmos.sym} -120 -80 0 0 {name=M1
l=0.13u
w=1.3u
ng=1
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {code_shown.sym} -500 -370 0 0 {name=s1 only_toplevel=false value="
.lib cornerMOSlv.lib mos_tt

.temp 27

.control
save all

tran 1p 5n

write cmos_inverter_vtc.raw

plot v(in) v(out)

.endc
"}
