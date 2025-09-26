################################################################
# 时钟信号（Bank34，必须统一3.3V）
################################################################
set_property PACKAGE_PIN W5 [get_ports clk]    ;# 原理图标注W5
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name clk -waveform {0.000 5.000} [get_ports clk]

################################################################
# 16位滑动开关（原理图左侧SW0-SW15）
# Bank电压统一为LVCMOS33（修正Bank冲突）
################################################################
# SW0-SW7（Bank0）
set_property PACKAGE_PIN V17 [get_ports {sw[0]}]   ;# SW0
set_property IOSTANDARD LVCMOS33 [get_ports {sw[0]}]
set_property PACKAGE_PIN V16 [get_ports {sw[1]}]   ;# SW1
set_property IOSTANDARD LVCMOS33 [get_ports {sw[1]}]
set_property PACKAGE_PIN W16 [get_ports {sw[2]}]   ;# SW2
set_property IOSTANDARD LVCMOS33 [get_ports {sw[2]}]
set_property PACKAGE_PIN W17 [get_ports {sw[3]}]   ;# SW3
set_property IOSTANDARD LVCMOS33 [get_ports {sw[3]}]
set_property PACKAGE_PIN W15 [get_ports {sw[4]}]   ;# SW4
set_property IOSTANDARD LVCMOS33 [get_ports {sw[4]}]
set_property PACKAGE_PIN V15 [get_ports {sw[5]}]   ;# SW5
set_property IOSTANDARD LVCMOS33 [get_ports {sw[5]}]
set_property PACKAGE_PIN W14 [get_ports {sw[6]}]   ;# SW6
set_property IOSTANDARD LVCMOS33 [get_ports {sw[6]}]
set_property PACKAGE_PIN W13 [get_ports {sw[7]}]   ;# SW7
set_property IOSTANDARD LVCMOS33 [get_ports {sw[7]}]

# SW8-SW15（Bank14，统一3.3V）
set_property PACKAGE_PIN V2  [get_ports {sw[8]}]   ;# SW8（原理图标注V2）
set_property IOSTANDARD LVCMOS33 [get_ports {sw[8]}]
set_property PACKAGE_PIN T3  [get_ports {sw[9]}]   ;# SW9（原理图T3）
set_property IOSTANDARD LVCMOS33 [get_ports {sw[9]}]
set_property PACKAGE_PIN T2  [get_ports {sw[10]}]  ;# SW10
set_property IOSTANDARD LVCMOS33 [get_ports {sw[10]}]
set_property PACKAGE_PIN R3  [get_ports {sw[11]}]  ;# SW11
set_property IOSTANDARD LVCMOS33 [get_ports {sw[11]}]
set_property PACKAGE_PIN W2  [get_ports {sw[12]}]  ;# SW12
set_property IOSTANDARD LVCMOS33 [get_ports {sw[12]}]
set_property PACKAGE_PIN U1  [get_ports {sw[13]}]  ;# SW13
set_property IOSTANDARD LVCMOS33 [get_ports {sw[13]}]
set_property PACKAGE_PIN T1  [get_ports {sw[14]}]  ;# SW14（原理图T1）
set_property IOSTANDARD LVCMOS33 [get_ports {sw[14]}]
set_property PACKAGE_PIN R2  [get_ports {sw[15]}]  ;# SW15
set_property IOSTANDARD LVCMOS33 [get_ports {sw[15]}]

################################################################
# 7段数码管（原理图右侧，Bank13）
################################################################
# 段码引脚（严格匹配原理图标注）
set_property PACKAGE_PIN W7 [get_ports {seg[0]}]   ;# CA（原理图U7）
set_property IOSTANDARD LVCMOS33 [get_ports {seg[0]}]
set_property PACKAGE_PIN W6 [get_ports {seg[1]}]   ;# CB（原理图V5）
set_property IOSTANDARD LVCMOS33 [get_ports {seg[1]}]
set_property PACKAGE_PIN U8 [get_ports {seg[2]}]   ;# CC（原理图U5）
set_property IOSTANDARD LVCMOS33 [get_ports {seg[2]}]
set_property PACKAGE_PIN V8 [get_ports {seg[3]}]   ;# CD（原理图V8）
set_property IOSTANDARD LVCMOS33 [get_ports {seg[3]}]
set_property PACKAGE_PIN U5 [get_ports {seg[4]}]   ;# CE（原理图U8）
set_property IOSTANDARD LVCMOS33 [get_ports {seg[4]}]
set_property PACKAGE_PIN V5 [get_ports {seg[5]}]   ;# CF（原理图W6）
set_property IOSTANDARD LVCMOS33 [get_ports {seg[5]}]
set_property PACKAGE_PIN U7 [get_ports {seg[6]}]   ;# CG（原理图W7）
set_property IOSTANDARD LVCMOS33 [get_ports {seg[6]}]

# 位选信号（原理图标注AN位置）
set_property PACKAGE_PIN U2 [get_ports {an[0]}]    ;# AN0（最右侧）
set_property IOSTANDARD LVCMOS33 [get_ports {an[0]}]
set_property PACKAGE_PIN U4 [get_ports {an[1]}]    ;# AN1
set_property IOSTANDARD LVCMOS33 [get_ports {an[1]}]
set_property PACKAGE_PIN V4 [get_ports {an[2]}]    ;# AN2
set_property IOSTANDARD LVCMOS33 [get_ports {an[2]}]
set_property PACKAGE_PIN W4 [get_ports {an[3]}]    ;# AN3（最左侧）
set_property IOSTANDARD LVCMOS33 [get_ports {an[3]}]

################################################################
# 小数点（原理图V7）
################################################################
set_property PACKAGE_PIN V7 [get_ports dp]
set_property IOSTANDARD LVCMOS33 [get_ports dp]