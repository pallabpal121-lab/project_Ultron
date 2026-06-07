files = [
    '/home/pallab-pal/eda/Thesis_2026/02_ltspice/schematics/asic_pressure.asc',
    '/home/pallab-pal/eda/Thesis_2026/02_ltspice/schematics/asic_temperature.asc'
]

target = 'C:\\Users\\palla\\OneDrive\\Desktop\\Thesis_2026\\'
replacement = '..\\..\\'

for file_path in files:
    with open(file_path, 'r', encoding='utf-8', errors='ignore') as f:
        content = f.read()
    
    new_content = content.replace(target, replacement)
    
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(new_content)
    print(f"Updated paths in {file_path}")
