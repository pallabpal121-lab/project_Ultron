# Professor Comments Audit - Thesis Revision

Source checked: `correction_need/pallab thesis4.pdf`  
Revised source checked: `thesis_latex_code_corrected.tex`  
Audit date: 25 May 2026

## Corrections Applied

| PDF page(s) | Professor's requirement | Status in revised source |
| --- | --- | --- |
| 1 | Title at top; institute once at bottom; logo near institute/department; title should reflect FPGA work rather than implying completed ASIC chip design | Updated title page and working title: *Reconfigurable Artificial Skin Interface for Prosthesis: Analog Front-End Simulation, RTL Design and FPGA Prototyping*. Final title wording remains subject to supervisor approval. |
| 4 | Use senior thesis certificate wording | Duplicate generic certificate removed; retained `CERTIFICATE BY THE SUPERVISOR` with the senior-sample statement. |
| 12 | Insert List of Figures | Figures are inserted in the source; LaTeX will populate the list after compilation passes. |
| 15 | Use "prosthesis" consistently | Thesis prose uses "prosthesis"; exact published titles containing "prosthetic" are preserved in references. |
| 16 | Correct sensor-array architecture heading | Chapter 1 now uses `Architectures for Control of Sensor Arrays`. |
| 17-20 | Introduction should cover background/objectives and AFE scope; move proposed-design detail to design chapters | Introduction now states AFE scope and objectives; detailed controller signals were removed from Chapter 3 and kept in Chapter 4. |
| 20-24 | Add deeper artificial-skin context, flexible electronics, robotics, sensors/actuators, figures and citations | Added cited introduction sections, an author-drawn literature context figure, sensor/actuator table, and a published-system comparison table. |
| 27-29 | Rename proposed architecture chapter and include overall block diagram; avoid unexplained signals | Chapter 3 is renamed and contains the system diagram; signal-level details are routed to Chapter 4. |
| 32-38 | Digital design chapter should lead with figures; clarify freeze operation; correct clock-gating discussion | Controller, sensor, actuator, freeze-protocol, and proposed hierarchical figures are in place; clock gating is qualified as requiring glitch-free implementation. |
| 41-46 | Move Verilog code into appendix; present results with figures | Main chapters contain no embedded Verilog listing; appendix code is retained and result figures/tables are used in Chapter 5. |
| 48-53 | Discuss FPGA work with digital results and include FPGA power numbers | Chapter 5 includes photographic prototype evidence and newly generated Vivado post-route utilization, timing, and preliminary power tables for the 16-sensor target. |
| 54-58 | Rename/merge conclusions chapters; make Chapter 6 discuss AFE simulations and reconfigurability | Conclusion title and merge are applied; Chapter 6 now explicitly covers reconfigurable front-end operation and simulation results. |
| 60 | Include Verilog code in appendices | Implemented RTL modules remain in appendices; the complete self-checking testbench is embedded in the LaTeX appendix so Overleaf compilation is self-contained. |
| 72 | Add flexible-electronics, robotics, electronic-skin, and prosthesis references; total around 30-40 | Bibliography expanded to 35 entries; every bibliography item is now cited in the revised text. |

## Evidence Corrections Found During Audit

The stored RTL project implements the 16-sensor prototype. No instantiated 256-sensor RTL design or automated test log was present, so the revised thesis now describes the 256-sensor arrangement as a proposed architectural extension rather than a verified result.

The retained simulator log records `PASS (10/10 checks passed)` for reset, non-zero selections in the two tested modes, PWM activity, and freeze disable/resume behavior. Claims requiring additional assertions, such as glitch-free sensor selection during an in-freeze mode write and measured lane-period changes, are now identified as required follow-up verification rather than completed results.

Vivado 2022.2 was run separately on the supplied 16-sensor top module for the Basys 3 Artix-7 target using a 100 MHz clock constraint. The post-route report gives 124 slice LUTs, 173 slice registers, 64 bonded I/O blocks, and one BUFGCTRL. It reports timing met with setup slack 5.932 ns and hold slack 0.149 ns. Vector-less power estimation reports 0.078 W total on-chip power, but with `Low` confidence because detailed clock and I/O activity were not supplied.

## Items Still Required Before College Submission

1. Obtain the supervisor's approval of the revised thesis title.
2. Ask whether the author-drawn cited literature figure is sufficient, or whether the supervisor specifically requires reproduced article figures; any reproduced figure must include source attribution and permitted use.
3. Rerun FPGA power reporting with final board constraints and simulation-annotated switching activity before presenting the 0.078 W estimate as a quantitative design result.
4. Add assertions or test evidence for sensor-selection stability during frozen configuration writes if this remains a claimed feature.
5. Disclose AI-assisted thesis editing to the supervisor in the manner requested in the annotation/email instruction.
6. Compile the final LaTeX source on a system with a LaTeX engine and review the title page, List of Figures, tables, figures, references, and page layout before submission.

## Separate Abstract Deliverable

An editable abstract document has been prepared at `08_submission_materials/Abstract_Pallab_Pal_Thesis_2026.docx` to address the professor's request for a separate editable abstract. Structural generation succeeded. Visual DOCX rendering could not be completed in this environment because LibreOffice is unavailable and unattended Microsoft Word export did not complete.
