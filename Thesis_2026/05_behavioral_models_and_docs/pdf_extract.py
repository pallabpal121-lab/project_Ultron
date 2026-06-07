#!/usr/bin/env python3
"""Extract text fragments from a PDF using only built-in Python."""

import re
from pathlib import Path

pdf_path = Path('C:/Users/palla/Downloads/pallab thesis4.pdf')
output_path = Path('C:/Users/palla/Documents/Codex/2026-05-09/files-mentioned-by-the-user-p1/pallab_thesis4_text.txt')

with open(pdf_path, 'rb') as f:
    raw = f.read()

# Look for text within parentheses and strings following Tj/TJ operators.
# This is a heuristic extractor for PDF text objects.

try:
    text = raw.decode('latin1')
except Exception:
    text = raw.decode('utf-8', errors='ignore')

strings = re.findall(r'\(([^\)]*)\)', text)
strings2 = re.findall(r'\[(.*?)\]\s*T[Jj]', text, re.S)

with open(output_path, 'w', encoding='utf-8') as out:
    out.write('--- Parentheses text ---\n')
    for s in strings[:500]:
        cleaned = ''.join(ch if 32 <= ord(ch) < 127 else ' ' for ch in s).strip()
        if cleaned:
            out.write(cleaned + '\n')
    out.write('\n--- Bracket/TJ text ---\n')
    for s in strings2[:200]:
        cleaned = ''.join(ch if 32 <= ord(ch) < 127 else ' ' for ch in s).strip()
        if cleaned:
            out.write(cleaned + '\n')

print(f'Extracted text to {output_path}')
