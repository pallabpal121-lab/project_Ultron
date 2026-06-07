from pathlib import Path

from docx import Document
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Inches, Pt, RGBColor


OUT_DIR = Path(__file__).parent
OUT_FILE = OUT_DIR / "Abstract_Pallab_Pal_Thesis_2026.docx"
BLUE = RGBColor(0x2E, 0x74, 0xB5)
DARK = RGBColor(0x1F, 0x4D, 0x78)
GRAY = RGBColor(0x60, 0x60, 0x60)


def set_font(run, name="Calibri", size=None, bold=None, color=None, italic=None):
    run.font.name = name
    run._element.get_or_add_rPr().rFonts.set(qn("w:ascii"), name)
    run._element.get_or_add_rPr().rFonts.set(qn("w:hAnsi"), name)
    if size is not None:
        run.font.size = Pt(size)
    if bold is not None:
        run.bold = bold
    if italic is not None:
        run.italic = italic
    if color is not None:
        run.font.color.rgb = color


def add_bottom_rule(paragraph, color="B7C9DA", size="8"):
    ppr = paragraph._p.get_or_add_pPr()
    borders = OxmlElement("w:pBdr")
    bottom = OxmlElement("w:bottom")
    bottom.set(qn("w:val"), "single")
    bottom.set(qn("w:sz"), size)
    bottom.set(qn("w:space"), "8")
    bottom.set(qn("w:color"), color)
    borders.append(bottom)
    ppr.append(borders)


def add_body(doc, text):
    paragraph = doc.add_paragraph()
    paragraph.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY
    paragraph.paragraph_format.space_before = Pt(0)
    paragraph.paragraph_format.space_after = Pt(6)
    paragraph.paragraph_format.line_spacing = 1.10
    run = paragraph.add_run(text)
    set_font(run, size=11)


def build():
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    doc = Document()
    section = doc.sections[0]
    section.page_width = Inches(8.5)
    section.page_height = Inches(11)
    section.top_margin = Inches(1)
    section.right_margin = Inches(1)
    section.bottom_margin = Inches(1)
    section.left_margin = Inches(1)
    section.header_distance = Inches(0.492)
    section.footer_distance = Inches(0.492)

    normal = doc.styles["Normal"]
    normal.font.name = "Calibri"
    normal._element.rPr.rFonts.set(qn("w:ascii"), "Calibri")
    normal._element.rPr.rFonts.set(qn("w:hAnsi"), "Calibri")
    normal.font.size = Pt(11)
    normal.paragraph_format.space_after = Pt(6)
    normal.paragraph_format.line_spacing = 1.10

    header = section.header.paragraphs[0]
    header.alignment = WD_ALIGN_PARAGRAPH.RIGHT
    hr = header.add_run("M.Tech Thesis Abstract | IIT (BHU) Varanasi")
    set_font(hr, size=9, color=GRAY)

    footer = section.footer.paragraphs[0]
    footer.alignment = WD_ALIGN_PARAGRAPH.CENTER
    fr = footer.add_run("Pallab Pal | Roll Number: 24092021 | 2026")
    set_font(fr, size=9, color=GRAY)

    title = doc.add_paragraph()
    title.alignment = WD_ALIGN_PARAGRAPH.CENTER
    title.paragraph_format.space_after = Pt(6)
    run = title.add_run("ABSTRACT")
    set_font(run, size=16, bold=True, color=BLUE)
    add_bottom_rule(title)

    thesis_title = doc.add_paragraph()
    thesis_title.alignment = WD_ALIGN_PARAGRAPH.CENTER
    thesis_title.paragraph_format.space_before = Pt(8)
    thesis_title.paragraph_format.space_after = Pt(10)
    run = thesis_title.add_run(
        "Reconfigurable Artificial Skin Interface for Prosthesis: "
        "Analog Front-End Simulation, RTL Design and FPGA Prototyping"
    )
    set_font(run, size=13, bold=True, color=DARK)

    metadata = doc.add_paragraph()
    metadata.alignment = WD_ALIGN_PARAGRAPH.CENTER
    metadata.paragraph_format.space_after = Pt(16)
    run = metadata.add_run(
        "Submitted by Pallab Pal (24092021) | Master of Technology | "
        "Digital Techniques and Instrumentation"
    )
    set_font(run, size=10, color=GRAY)

    paragraphs = [
        "Artificial skin systems for prosthesis aim to restore sensory perception in artificial limbs by integrating distributed tactile sensors, an analog front-end (AFE), digital scan control, and actuator interfaces. As sensor density increases, coordinated signal conditioning and deterministic low-overhead scanning become critical under the size, power, and reliability constraints of a wearable biomedical system.",
        "This thesis presents a mixed-signal-oriented architecture for artificial skin for prosthesis. Its digital subsystem provides control-datapath separation, programmable clock management for sensor grouping, and a freeze protocol for controlled runtime reconfiguration. The controller derives four programmable clock lanes from a master clock and supports 4 x 4 and 2 x 8 operating modes for the implemented 16-sensor prototype.",
        "The digital modules were implemented in synthesizable Verilog HDL and evaluated through RTL simulation and FPGA prototyping. For the 16-sensor digital prototype, a Vivado implementation assessment on the Basys 3 Artix-7 target verified timing closure under a 100 MHz constraint. In addition, the 16-sensor design was physically realized using the OpenLane ASIC flow targeting the SkyWater 130 nm CMOS PDK. The resulting physical layout occupies a core area of 16,583.4 square micrometers (66.76% cell utilization) with 1265 placed instances, achieves full timing closure at 100 MHz with positive slacks across all process corners, and has zero DRC, LVS, and antenna violations. Post-layout extraction estimates a total dynamic and leakage power of 1.314 mW.",
        "In parallel, representative pressure and temperature AFE paths were simulated in LTspice and examined in a file-based mixed-signal analysis flow. Digitized results preserve selected U2 activity after the operating-mode transition while isolating the U1 paths in Mode 1, with an identified transition settling interval of 18 microseconds. These results demonstrate the interface between configurable digital selection and simulation-level analog conditioning without claiming a fabricated sensor-specific AFE.",
        "A hierarchical 256-sensor arrangement is proposed by replication of 16-sensor blocks under centralized coordination; its RTL integration and physical verification remain future work. The thesis therefore establishes a verified 16-sensor digital prototype, a completed physical ASIC layout, a simulation-level AFE interface, and a documented FPGA implementation assessment as a foundation for subsequent silicon fabrication and mixed-signal ASIC development for artificial skin for prosthesis.",
    ]
    for text in paragraphs:
        add_body(doc, text)

    doc.core_properties.title = "Abstract - Reconfigurable Artificial Skin Interface for Prosthesis"
    doc.core_properties.author = "Pallab Pal"
    doc.core_properties.subject = "M.Tech Thesis Abstract"
    doc.save(OUT_FILE)
    print(str(OUT_FILE))


if __name__ == "__main__":
    build()
