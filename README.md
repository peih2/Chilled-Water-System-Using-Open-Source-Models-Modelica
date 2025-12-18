# Dynamic Response and PI-Based Control Optimization for a Building Chilled Water System

This repository contains the final course project:

**Dynamic Response and PI-Based Control Optimization for a Building Chilled Water System Using Open-Source Models**

The project focuses on modeling, simulation, and PI-based control optimization of a multi-unit building chilled water plant using **Modelica** and the **IBPSA Buildings Library**. Dynamic response, control stability, and energy-related behavior under different operating conditions are investigated through nonlinear simulations and control-oriented analysis.

---

## Project Overview

- Developed a high-fidelity chilled water plant (CWP) model using the Modelica Buildings Library  
- The plant consists of four independent and identical units  
- Each unit integrates:
  - Chillers  
  - Cooling towers  
  - Cooling water pumps  
  - Chilled water pumps  
  - Plate heat exchangers (BPHE)
- Implemented multi-loop PI control strategies for:
  - Cooling tower outlet temperature  
  - Cooling water supply–return temperature difference  
  - Load-side differential pressure
- Performed dynamic simulations, controller tuning, and local linearization analysis
- Evaluated system stability and energy performance under multiple operating scenarios

All detailed modeling assumptions, control logic, and simulation results are documented in the project report.

---

## System Architecture

The figure below illustrates the overall structure of the chilled water plant model.
Each unit integrates a cooling tower, chiller, plate heat exchanger (BPHE), and pumps,
and supplies chilled water to the users through a closed-loop system.

<p align="center">
  <img src="figures/system_architecture.png" width="650">
</p>



## Dependency Notice

### IBPSA Buildings Library (Required)

The Modelica models used in this project rely on the **IBPSA Buildings Library**.

Due to file size and dependency considerations, the Buildings library itself is **not included** in this repository.

Please install and load the Buildings library in your Modelica environment before running the simulations.

Official download link (LBNL):  
https://simulationresearch.lbl.gov/modelica/download.html

> Tip: It is recommended to extract the library using **7-Zip** to avoid path-length or extraction issues on Windows.

---

## Simulation Environment

- Modelica-compliant simulation tool (e.g., Dymola)
- IBPSA Buildings Library
- Windows OS recommended

---

## How to Run

1. Install and load the IBPSA Buildings Library in your Modelica environment  
2. Open the main chilled water plant model located in `SourceCode/CoolingStation/`  
3. Verify that all library paths are correctly configured  
4. Run the provided `.mos` scripts in the `Scripts/` folder for:
   - Single-case simulations  
   - Batch execution of multiple operating scenarios  
5. Analyze results using built-in plotting tools or exported simulation data

---

## Key Features

- Physics-based, fully nonlinear HVAC system modeling
- Custom PI controller design suitable for HVAC applications
- Modular system architecture enabling:
  - Flexible control mode switching  
  - Component-level analysis  
  - Future extension to advanced control strategies
- Control-oriented local linearization for stability insight
- Energy performance comparison under varying environmental conditions

---

## Author

**Hengrui Pei**  
Department of Electrical, Computer, and Systems Engineering  
Rensselaer Polytechnic Institute  
Email: peih2@rpi.edu

---

## Acknowledgment

This project makes use of the open-source **IBPSA Buildings Library**, developed and maintained by Lawrence Berkeley National Laboratory (LBNL) and the Modelica community.


## Repository Structure

