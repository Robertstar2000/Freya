# FREYA Lab-on-Chip — preliminary engineering concept
27 November 2026

Source: ChatGPT FREYA Lab-on-Chip design discussion and Benner outline dated 12 November 2026. Safe inert-media demonstrator only; no hazardous reagents, radioactive materials or biological growth procedures.

## Integration baseline
2 kg probe; 300 mm height; 100 mm head; 65 mm lower body. Five independent sample tubes and five identical chips, three optical sensors per chip. Flexible connections and independent circuit isolation. Preserve existing mission phase ordering and controlling requirements.

## Proposed parameters (unvalidated)
Chip envelope 30 x 12 x 7.5 mm; three 4 mm diameter by 1 mm deep optical cells (12.57 microliters each); 5 g target per chip, 25 g total excluding shared hardware. Pressure setpoint TBD by science and safety review. Use approved low-pressure inert test equipment, pressure monitoring, isolation and overpressure protection; no actual pressure-vessel design qualification implied.

## Readout
Controlled illumination and three photosensors per chip. Dark-corrected absorbance A = -log10((I-Id)/(I0-Id)); reject nonpositive or saturated readings. Use inert optical calibration standards. Optional detector interface tested with synthetic electronic pulses only. Telemetry: 15 intensity and absorbance channels, five pressure and temperature channels, five optional synthetic count channels, elapsed time, battery voltage and five health statuses.

## Power estimates
Emitters 150 mW, sensors/amplifiers 75 mW, pressure/temperature sensors 50 mW, controller 50 mW; 325 mW active total. At 1% duty cycle, idealized 3.25 mW average excluding standby, heating, actuation, radio and optional detector loads. All estimates require validation.

## Codex implementation handoff
Add a Lab-on-Chip Science Subsystem panel to the existing simulator, with a single shared parameter model. Include assembled/exploded CAD views, five-chip packaging, inert pressure architecture and optical readout demonstrator. Link mass and power to probe budgets without double counting. Add requirements traceability and tests for channel count, volume, mass, duty cycle, invalid optical inputs, telemetry and existing mission regression. Preserve existing requirements and source references. Import original FREYA_LOC.scad and FREYA_LOC.png from the chat attachments when available; do not claim these are included in this file. Run npm test and browser checks before publishing. Do not represent simulated results as evidence of life or flight qualification.

## Open verification
Packaging, mass, containment, isolation, optical alignment/calibration, thermal and impact survival, telemetry, planetary protection and science-team approval. Original CAD and image not included in this commit. No flight assay chemistry specified.
