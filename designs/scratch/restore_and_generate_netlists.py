# Original netlist template with ADC blocks
template = """* {FILE_COMMENT}
M1 N017 N014 N016 N016 NMOS
M2 N017 N019 N020 N020 NMOS
M3 N017 N021 N022 N022 NMOS
M4 N017 N023 N024 N024 NMOS
M5 N005 N012 N013 N013 NMOS
M6 N005 N010 N011 N011 NMOS
M7 N005 N008 N009 N009 NMOS
M8 N005 N001 N004 N004 NMOS
M9 N017 MODE N005 N005 NMOS
R1 N006 0 1Meg
R5 N003 0 10k
R6 {PREFIX}U2_OUT N003 {GAIN_R}
V1 N004 0 PWL file="..\\..\\03_sensor_data\\{TYPE}\\{T_CHAR}1.txt"
V2 N009 0 PWL file="..\\..\\03_sensor_data\\{TYPE}\\{T_CHAR}2.txt"
V3 N011 0 PWL file="..\\..\\03_sensor_data\\{TYPE}\\{T_CHAR}3.txt"
V4 N013 0 PWL file="..\\..\\03_sensor_data\\{TYPE}\\{T_CHAR}4.txt"
V5 N016 0 PWL file="..\\..\\03_sensor_data\\{TYPE}\\{T_CHAR}5.txt"
V6 N020 0 PWL file="..\\..\\03_sensor_data\\{TYPE}\\{T_CHAR}6.txt"
V7 N022 0 PWL file="..\\..\\03_sensor_data\\{TYPE}\\{T_CHAR}7.txt"
V8 N024 0 PWL file="..\\..\\03_sensor_data\\{TYPE}\\{T_CHAR}8.txt"
V9 N001 0 PWL file="..\\..\\04_mixed_signal_flow\\generated\\control\\{TYPE}_sel0.txt"
V10 N008 0 PWL file="..\\..\\04_mixed_signal_flow\\generated\\control\\{TYPE}_sel1.txt"
V11 N010 0 PWL file="..\\..\\04_mixed_signal_flow\\generated\\control\\{TYPE}_sel2.txt"
V12 N012 0 PWL file="..\\..\\04_mixed_signal_flow\\generated\\control\\{TYPE}_sel3.txt"
V13 N014 0 PWL file="..\\..\\04_mixed_signal_flow\\generated\\control\\{TYPE}_sel4.txt"
V14 N019 0 PWL file="..\\..\\04_mixed_signal_flow\\generated\\control\\{TYPE}_sel5.txt"
V15 N021 0 PWL file="..\\..\\04_mixed_signal_flow\\generated\\control\\{TYPE}_sel6.txt"
V16 N023 0 PWL file="..\\..\\04_mixed_signal_flow\\generated\\control\\{TYPE}_sel7.txt"
V17 MODE 0 PWL file="..\\..\\04_mixed_signal_flow\\generated\\control\\mode_ctrl.txt"
X§U2 N006 N003 N002 0 {PREFIX}U2_OUT level1 Avol=1Meg GBW=10Meg Vos=0 En=0 Enk=0 In=0 Ink=0 Rin=500Meg ;§pnba In+)In-)V+)V-)OUT
V18 N002 0 5
R7 {PREFIX}U2_OUT 0 100k
S_M10 {PREFIX}U1_IN N017 MODE_BAR 0 SW_M10
S_U1_SHUNT {PREFIX}U1_IN 0 MODE 0 SW_M10
V19 MODE_BAR 0 PWL file="..\\..\\04_mixed_signal_flow\\generated\\control\\mode_ctrl_inv.txt"
X§U1 {PREFIX}U1_IN N015 N018 0 {PREFIX}U1_OUT level1 Avol=1Meg GBW=10Meg Vos=0 En=0 Enk=0 In=0 Ink=0 Rin=500Meg ;§pnba In+)In-)V+)V-)OUT
R2 {PREFIX}U1_IN 0 1Meg
R4 0 {PREFIX}U1_OUT 100k
R3 N015 0 10k
R8 {PREFIX}U1_OUT N015 {GAIN_R}
V20 N018 0 5
M11 N005 N007 N006 N006 BSP89
V21 N007 0 5
X§XADC_{PREFIX}U2 {PREFIX}U2_OUT 0 {PREFIX}ADC_U2_CODE {PREFIX}ADC_U2_B11 {PREFIX}ADC_U2_B10 {PREFIX}ADC_U2_B9 {PREFIX}ADC_U2_B8 {PREFIX}ADC_U2_B7 {PREFIX}ADC_U2_B6 {PREFIX}ADC_U2_B5 {PREFIX}ADC_U2_B4 {PREFIX}ADC_U2_B3 {PREFIX}ADC_U2_B2 {PREFIX}ADC_U2_B1 {PREFIX}ADC_U2_B0 flash_adc_12bit ;§pnba IN)GND)CODE)B11)B10)B9)B8)B7)B6)B5)B4)B3)B2)B1)B0
X§XADC_{PREFIX}U1 {PREFIX}U1_OUT 0 {PREFIX}ADC_U1_CODE {PREFIX}ADC_U1_B11 {PREFIX}ADC_U1_B10 {PREFIX}ADC_U1_B9 {PREFIX}ADC_U1_B8 {PREFIX}ADC_U1_B7 {PREFIX}ADC_U1_B6 {PREFIX}ADC_U1_B5 {PREFIX}ADC_U1_B4 {PREFIX}ADC_U1_B3 {PREFIX}ADC_U1_B2 {PREFIX}ADC_U1_B1 {PREFIX}ADC_U1_B0 flash_adc_12bit ;§pnba IN)GND)CODE)B11)B10)B9)B8)B7)B6)B5)B4)B3)B2)B1)B0
.model NMOS NMOS
.model PMOS PMOS
.lib C:\\users\\pallab-pal\\AppData\\Local\\LTspice\\lib\\cmp\\standard.mos
.model SW_M10 SW(Ron=1 Roff=1G Vt=2.5 Vh=0.1)
.tran 200u
.lib flash_adc_12bit.sub
.lib UniversalOpAmp1.lib
.backanno
.end
"""

# Temperature configuration
temp_content = template.format(
    FILE_COMMENT="Z:\\home\\pallab-pal\\eda\\Thesis_2026\\02_ltspice\\schematics\\asic_temperature.asc",
    PREFIX="T_",
    GAIN_R="90k",
    TYPE="temperature",
    T_CHAR="t"
)

# Pressure configuration
press_content = template.format(
    FILE_COMMENT="Z:\\home\\pallab-pal\\eda\\Thesis_2026\\02_ltspice\\schematics\\asic_pressure.asc",
    PREFIX="P_",
    GAIN_R="10k",
    TYPE="pressure",
    T_CHAR="p"
)

with open('/home/pallab-pal/eda/Thesis_2026/02_ltspice/schematics/asic_temperature.net', 'w', encoding='utf-8') as f:
    f.write(temp_content)

with open('/home/pallab-pal/eda/Thesis_2026/02_ltspice/schematics/asic_pressure.net', 'w', encoding='utf-8') as f:
    f.write(press_content)

print("Successfully generated both relative-path netlists.")
