import fitz  # PyMuPDF
import numpy as np

input_pdf = "/home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build/my_thesis.pdf"
doc = fitz.open(input_pdf)
color_pages = []
bw_pages = []

print("Analyzing pages for color content...")
for page_num in range(len(doc)):
    page = doc.load_page(page_num)
    pix = page.get_pixmap(colorspace=fitz.csRGB, dpi=72)
    img = np.frombuffer(pix.samples, dtype=np.uint8).reshape(pix.h, pix.w, pix.n)
    
    r = img[:,:,0].astype(np.int32)
    g = img[:,:,1].astype(np.int32)
    b = img[:,:,2].astype(np.int32)
    
    diff_rg = np.abs(r - g)
    diff_gb = np.abs(g - b)
    diff_rb = np.abs(r - b)
    
    # Check if max difference is > 5 to account for subpixel anti-aliasing artifacts
    if np.max(diff_rg) > 5 or np.max(diff_gb) > 5 or np.max(diff_rb) > 5:
        color_pages.append(page_num)
    else:
        bw_pages.append(page_num)

print(f"Total pages: {len(doc)}")
print(f"Color pages ({len(color_pages)}): {[p+1 for p in color_pages]}")
print(f"B&W pages ({len(bw_pages)}): {[p+1 for p in bw_pages]}")

# Create B&W PDF
doc_bw = fitz.open()
for p in bw_pages:
    doc_bw.insert_pdf(doc, from_page=p, to_page=p)
bw_out = "/home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build/my_thesis_bw_pages.pdf"
doc_bw.save(bw_out)
doc_bw.close()
print(f"Saved B&W pages to {bw_out}")

# Create Color PDF
doc_color = fitz.open()
for p in color_pages:
    doc_color.insert_pdf(doc, from_page=p, to_page=p)
color_out = "/home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build/my_thesis_color_pages.pdf"
doc_color.save(color_out)
doc_color.close()
print(f"Saved Color pages to {color_out}")

doc.close()
