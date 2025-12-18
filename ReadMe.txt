# Dynamic Response and PI-Based Control Optimization for a Building Chilled Water System

This repository contains the materials for the final course project:

**Dynamic Response and PID-Based Control Optimization for a Building Chilled Water System Using Open-Source Models**

The project focuses on modeling, simulation, and PI-based control optimization of a multi-unit chilled water plant using **Modelica** and the **IBPSA Buildings Library**. Dynamic performance, control stability, and energy behavior under different operating conditions are investigated through nonlinear simulations and control-oriented analysis.

---

## Project Overview

- Developed a high-fidelity chilled water plant (CWP) model using the Modelica Buildings Library  
- The plant consists of four independent and identical units  
- Each unit includes:
  - Chillers  
  - Cooling towers  
  - Cooling water pumps  
  - Chilled water pumps  
  - Plate heat exchangers (BPHE)
- Implemented multi-loop PI control strategies for:
  - Cooling tower outlet temperature  
  - Cooling water supply–return temperature difference  
  - Load-side differential pressure
- Performed dynamic simulations, PI parameter tuning, and local linearization analysis
- Conducted energy performance comparisons under different wet-bulb temperatures and cooling tower setpoints

All detailed modeling assumptions, control logic, and simulation results are documented in the final project report.

## System Architecture

<p align="center">
  <img src="images/system_diagram.png" width="600">
</p>

---

---

## Important Notes

### 1. Buildings Library Dependency

The Modelica models used in this project rely on the **IBPSA Buildings Library**.

Due to file size and dependency considerations, the Buildings library itself is **not included** in this repository.

To run the simulations, please install and load the Buildings library in your Modelica environment.

Official download link (LBNL):
https://simulationresearch.lbl.gov/modelica/download.html

---

### 2. Presentation Files

- The **PDF presentation** is generated from the original, full-length presentation (before slide reduction).
- The submitted **PPTX presentation** is a condensed version (≤10 slides), prepared to meet the final project presentation requirement.
- All complete technical details are included in the final project report.

---

## Software Requirements

- Modelica-compliant simulation environment (e.g., Dymola)
- IBPSA Buildings Library
- Windows OS recommended

> Tip: It is recommended to extract the Buildings library using **7-Zip** to avoid path-length or extraction issues.

---

## How to Run

1. Install and load the IBPSA Buildings Library
2. Open the main chilled water plant model (`.mo` files) in your Modelica environment
3. Verify library paths are correctly configured
4. Run the provided `.mos` scripts for single-case or batch simulations
5. Analyze results using built-in plotting tools or exported data

---

## Author

**Hengrui Pei**  
Department of Electrical, Computer, and Systems Engineering  
Rensselaer Polytechnic Institute  
Email: peih2@rpi.edu

---

## Acknowledgment

This project makes use of the open-source **IBPSA Buildings Library**, developed and maintained by Lawrence Berkeley National Laboratory (LBNL) and the Modelica community.


