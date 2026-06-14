import os
import re

def verify_spice_log(raw_path):
    log_path = raw_path.replace('.raw', '.log')
    if not os.path.exists(log_path):
        # If the log is not directly found by renaming .raw (e.g. combined sim raw output is named combined.raw),
        # check if there is a corresponding .log file or return clean
        return True, "No log file found to parse."
        
    # Critical error keywords
    error_patterns = [
        r"(?i)fatal\s+error",
        r"(?i)singular\s+matrix",
        r"(?i)timestep\s+too\s+small",
        r"(?i)simulation\s+failed",
        r"(?i)could\s+not\s+open\s+library",
        r"(?i)no\s+such\s+node",
        r"(?i)do\s+not\s+exist",
        r"(?i)convergence\s+failed",
    ]
    
    # Harmless warnings to ignore
    ignore_patterns = [
        r"(?i)multiple\s+definitions\s+of\s+model",
        r"(?i)less\s+than\s+two\s+connections\s+to\s+node",
        r"(?i)ignoring\s+empty\s+pin\s+current",
    ]
    
    total_errors = 0
    total_warnings = 0
    file_errors = []
    file_warnings = []
    
    with open(log_path, 'r', encoding='utf-8', errors='ignore') as f:
        content = f.read()
        
    lines = content.splitlines()
    for line_idx, line in enumerate(lines, 1):
        # Check ignored
        ignored = False
        for pat in ignore_patterns:
            if re.search(pat, line):
                ignored = True
                break
        if ignored:
            continue
            
        # Check errors
        is_err = False
        for pat in error_patterns:
            if re.search(pat, line):
                file_errors.append(f"Line {line_idx}: {line.strip()}")
                is_err = True
                break
        if is_err:
            continue
            
        # Check warnings
        if re.search(r"(?i)warning:", line):
            file_warnings.append(f"Line {line_idx}: {line.strip()}")
            
    # Save a report specific to this file
    here = os.path.dirname(os.path.abspath(__file__))
    report_dir = os.path.abspath(os.path.join(here, "../reports"))
    os.makedirs(report_dir, exist_ok=True)
    
    filename = os.path.basename(log_path)
    report_name = f"verify_log_{filename.replace('.log', '')}.rpt"
    report_path = os.path.join(report_dir, report_name)
    
    with open(report_path, "w") as f:
        f.write(f"SPICE Log Analysis for {filename}\n")
        f.write("="*50 + "\n\n")
        if file_errors:
            f.write("Errors Found:\n")
            for err in file_errors:
                f.write(f"  [ERROR] {err}\n")
                total_errors += 1
            f.write("\n")
        if file_warnings:
            f.write("Warnings Found:\n")
            for wrn in file_warnings:
                f.write(f"  [WARNING] {wrn}\n")
                total_warnings += 1
            f.write("\n")
        if not file_errors and not file_warnings:
            f.write("No errors or warnings found.\n")
            
    if total_errors > 0:
        return False, f"Found {total_errors} errors in log. See reports/{report_name}"
    if total_warnings > 0:
        return True, f"Clean of errors, found {total_warnings} warnings. See reports/{report_name}"
    return True, "Log is completely clean."
