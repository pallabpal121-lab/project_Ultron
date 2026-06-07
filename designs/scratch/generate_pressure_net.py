import re

temp_net_path = '/home/pallab-pal/eda/Thesis_2026/02_ltspice/schematics/asic_temperature.net'
press_net_path = '/home/pallab-pal/eda/Thesis_2026/02_ltspice/schematics/asic_pressure.net'

with open(temp_net_path, 'r', encoding='utf-8') as f:
    lines = f.readlines()

new_lines = []
for line in lines:
    # 1. Update title/comment line
    if line.startswith('*'):
        line = line.replace('temperature', 'pressure')
        new_lines.append(line)
        continue
    
    # 2. Update gain resistors (R6 and R8: 90k in temperature, 10k in pressure)
    if re.match(r'^R6\s+', line):
        line = line.replace('90k', '10k')
    elif re.match(r'^R8\s+', line):
        line = line.replace('90k', '10k')
        
    # 3. Update stimulus paths
    line = line.replace('C:\\Users\\palla\\OneDrive\\Desktop\\Thesis_2026\\', '..\\..\\')
    line = line.replace('temperature', 'pressure')
    
    # 4. Update file names (t1.txt -> p1.txt, etc.)
    for i in range(1, 9):
        line = line.replace(f'\\t{i}.txt', f'\\p{i}.txt')
        
    # 5. Update signal prefix (T_ -> P_)
    line = line.replace('T_U2_OUT', 'P_U2_OUT')
    line = line.replace('T_U1_OUT', 'P_U1_OUT')
    line = line.replace('T_U1_IN', 'P_U1_IN')
    line = line.replace('T_ADC_', 'P_ADC_')
    line = line.replace('X§XADC_T_', 'X§XADC_P_')
    
    # 6. Resolve any remaining hardcoded appdata standard.mos paths to relative/system paths
    line = line.replace('C:\\Users\\palla\\AppData\\Local\\LTspice\\', '..\\..\\AppData\\Local\\LTspice\\')
    
    new_lines.append(line)

# Write out the generated pressure netlist
with open(press_net_path, 'w', encoding='utf-8') as f:
    f.writelines(new_lines)

print(f"Successfully generated {press_net_path}")
