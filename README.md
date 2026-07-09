# Analog IC Design Learning Portfolio

This repository contains my analog IC design learning work using Xschem, ngspice, IIC-OSIC-TOOLS, and the IHP SG13G2 PDK.

The goal of this repository is to document my hands-on progress in MOSFET characterization, schematic simulation, and basic analog IC design workflows.

## Labs

| Lab | Description | Status |
|---|---|---|
| `dc_lv_nmos` | DC characterization of a low-voltage NMOS transistor | Completed |
| `dc_lv_pmos` | DC characterization of a low-voltage PMOS transistor | Completed |
| `cmos_inverter` | CMOS inverter schematic simulation using Xschem/ngspice with the IHP SG13G2 PDK. | Schematic simulation completed |

## Repository Structure

Each lab folder follows this structure:

    labs/
    └── lab_name/
        ├── docs/
        │   └── lab_name.pdf
        ├── lab_name.sch
        └── lab_name.save

Each lab contains:

- `.sch` — Xschem schematic testbench
- `.save` — ngspice saved signals and device parameters
- `docs/` — exported PDF documentation from Confluence

Generated simulation files are not included in this repository.

## Lab Workflow

For each lab, the workflow is:

1. Build or modify the schematic testbench in Xschem.
2. Define the required DC sweep in the ngspice control block.
3. Save important node voltages, source currents, and MOSFET parameters using a `.save` file.
4. Run the simulation in ngspice.
5. Plot the required results.
6. Document the schematic, simulation setup, plots, interpretation, and reproducibility steps in Confluence.
7. Export the Confluence page as a PDF.
8. Copy only the clean portfolio files into this GitHub repository.
9. Update this README when a new lab is added.

## Completed Work

### `dc_lv_nmos`

Characterized the low-voltage NMOS transistor using DC sweeps.

Main results:

- `ID vs VGS`
- `ID vs VDS`
- `gm`
- `gds`

### `dc_lv_pmos`

Characterized the low-voltage PMOS transistor using DC sweeps.

Main results:

- `ID vs VSG`
- `ID vs VSD`
- `gm`
- `gds`

For PMOS results, current magnitude was interpreted carefully because SPICE current-reference direction can make PMOS current appear negative. The plotted current magnitude used `abs(i(vd))`.

### `cmos_inverter`

Built a transistor-level CMOS inverter from scratch using `sg13_lv_pmos` and `sg13_lv_nmos`.

Main results:

- DC voltage transfer curve
- transient switching response
- transient response with `10f` output load capacitor

## Tools Used

- Xschem
- ngspice
- IIC-OSIC-TOOLS
- IHP SG13G2 PDK
- WSL
- GitHub
- Confluence

## Files Not Included

The following files are excluded because they are generated outputs or environment-specific files:

- `.raw`
- `.spice`
- `.log`
- `.out`
- `.data`
- `.mt0`
- full PDK folders
- full cloned AICD repository

## Purpose

This repository serves as a clean portfolio of my analog IC design learning progress. Full explanations and lab writeups are documented in Confluence and exported as PDF files inside each lab's `docs/` folder.
