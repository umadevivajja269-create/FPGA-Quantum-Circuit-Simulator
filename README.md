# FPGA-Based Accelerator for Quantum Circuit Simulation

**A Configurable, Application-Specific FPGA Architecture for Quantum Circuit Simulation**

An FPGA-based hardware implementation of existing quantum circuit simulation operations using Verilog RTL on the Xilinx Basys 3 platform. The system integrates a Python reference model for functional verification and a UART-based graphical user interface for circuit configuration and hardware interaction.

---

## Overview

Quantum circuit simulation involves representing quantum states and applying quantum gate operations to determine the resulting state of a circuit. These operations require repeated numerical computations, particularly as the number of qubits and gate operations increases.

This project investigates the implementation of existing quantum circuit simulation operations using dedicated, application-specific FPGA hardware.

Rather than developing a new quantum algorithm, the work focuses on translating established quantum state transformations into a configurable RTL architecture. The design uses fixed-point arithmetic to process quantum state amplitudes and calculate the resulting state probabilities.

A Python reference model provides a software-based verification platform, while a UART interface enables communication between the FPGA and a PC-based graphical user interface.

## Problem Definition

Conventional quantum circuit simulation is commonly performed through software running on classical computing platforms. The underlying operations involve repeated state-vector updates and complex-number arithmetic.

This project explores an alternative hardware implementation by mapping these existing computational operations onto dedicated FPGA logic.

The objective is to investigate the feasibility and engineering trade-offs of FPGA-based quantum circuit simulation in terms of hardware architecture, numerical accuracy, execution latency, and resource utilization.

## Technical Contribution

The central contribution is the design and implementation of a configurable, application-specific FPGA architecture for quantum circuit simulation.

The work concentrates on five engineering aspects:

- **Hardware Architecture:** Design of dedicated RTL modules for quantum state initialization, gate execution, state updates, and probability calculation.
- **Hardware Mapping:** Translation of existing quantum gate operations into FPGA-compatible digital logic.
- **Numerical Implementation:** Application of signed fixed-point Q2.14 arithmetic for quantum state representation and computation.
- **Hardware–Software Integration:** Integration of FPGA hardware with a Python reference model and UART-based GUI.
- **Verification and Evaluation:** Functional comparison against the Python reference model and evaluation of FPGA execution latency and resource utilization.

The research is focused on hardware implementation and architecture evaluation, not on proposing new quantum algorithms or quantum computing principles.

## System Architecture

The system is organized into three interconnected components:

**1. FPGA Processing Architecture**

Implements configurable quantum circuit operations using Verilog RTL. It handles state initialization, instruction processing, quantum gate execution, state updates, and probability calculations.

**2. Python Reference Model**

Provides a software implementation of the supported quantum circuit operations. Its outputs are used as reference values for verifying the FPGA computations.

**3. FPGA Development and Verification Flow**

The hardware design is developed and evaluated using the Xilinx Vivado environment, followed by FPGA implementation and hardware demonstration.

The Python GUI communicates with the FPGA through UART for circuit configuration and result retrieval.

### Architecture Diagram

![FPGA-Based Quantum Circuit Simulation Architecture](image/architecture.png)

*Figure 1. Overall system architecture and FPGA implementation flow.*

## Hardware Architecture

The RTL design is divided into functional hardware modules.

| Module | Responsibility |
|---|---|
| Input Interface | Receives circuit configuration |
| Circuit Controller | Coordinates circuit execution |
| Instruction Memory | Stores gate instructions |
| Initial State Generator | Initializes the quantum state |
| State Memory | Stores quantum state amplitudes |
| Gate Processing Unit | Performs quantum gate operations |
| State Update Logic | Updates the state vector |
| Probability Calculation Unit | Calculates output probabilities |
| Output Interface | Provides computation results |

## Supported Quantum Operations

| Gate | Operation |
|---|---|
| H | Hadamard transformation |
| X | Pauli-X transformation |
| S | Phase transformation |
| SDG | Inverse phase transformation |
| CNOT | Controlled-NOT operation |

The supported operations are implemented using Verilog RTL to perform transformations on the quantum state vector.

## Hardware and Software Environment

### Hardware Platform

| Parameter | Specification |
|---|---|
| Development Board | Digilent Basys 3 |
| FPGA Device | Xilinx Artix-7 XC7A35T |
| Clock Frequency | 100 MHz |
| Communication | UART |
| Supported Qubits | 1–4 |

### Development Tools

| Tool | Purpose |
|---|---|
| Verilog HDL | Hardware description and RTL design |
| Xilinx Vivado 2023.2 | Simulation, synthesis, and implementation |
| Python | Reference model and GUI development |
| UART Serial Interface | PC-to-FPGA communication |

### Numerical Representation

The design uses signed fixed-point Q2.14 representation for quantum state amplitude processing.

This representation provides a hardware-oriented approach to numerical computation while introducing quantization effects that must be considered during verification.

## Hardware Interaction

The implementation provides two methods of interacting with the FPGA hardware.

**Manual FPGA Interface**

- Circuit configuration through Basys 3 switches and buttons.
- Hardware execution of configured quantum operations.
- Result indication through onboard LEDs.

**UART-Based GUI**

- Circuit configuration through a Python graphical interface.
- Serial communication between the PC and FPGA.
- Execution of quantum circuit operations on the FPGA.
- Retrieval and display of computation results.

Both interfaces use the same underlying quantum circuit processing architecture.

## Verification and Performance Evaluation

Functional verification is performed by comparing the FPGA-generated results with the corresponding Python reference model outputs.

The evaluation considers:

| Evaluation Parameter | Purpose |
|---|---|
| Functional Correctness | Verify quantum gate operations |
| Numerical Accuracy | Assess fixed-point computation accuracy |
| Reference Comparison | Compare FPGA and Python outputs |
| Execution Latency | Measure hardware execution cycles |
| Resource Utilization | Evaluate FPGA logic and memory usage |

Performance results should be reported using actual Vivado implementation reports and measured hardware execution data.

## Results and Comparison

This section presents the comparison between the FPGA hardware implementation and the Python reference model. The comparison is intended to evaluate functional consistency and numerical accuracy.

### FPGA and Python Reference Model Comparison Table

The following table presents the comparison of quantum state outputs obtained from the FPGA implementation and the Python reference model.

![FPGA and Python Reference Model Comparison Table](conclusion/comparison_table.png)

*Figure 2. Comparison table of FPGA hardware outputs and Python reference model results.*

### Graphical Comparison

The following graph provides a visual comparison of the corresponding results generated by the FPGA implementation and Python reference model.

![FPGA and Python Reference Model Graphical Comparison](conclusion/comparison_graph.png)

*Figure 3. Graphical comparison of FPGA and Python reference model outputs.*

## FPGA Implementation Flow

The design follows the standard FPGA development process:

1. RTL Architecture and Module Design
2. Functional RTL Simulation
3. Logic Synthesis
4. Technology Mapping
5. Placement and Routing
6. Timing Analysis
7. Bitstream Generation
8. FPGA Programming and Hardware Validation

## Project Repository Structure




## Project Status

The project covers RTL development, Python reference modelling, functional verification, UART-based GUI integration, and Basys 3 FPGA implementation.

The implemented system supports configurable quantum circuit execution and result retrieval through the available hardware interfaces.

## Future Development

Potential extensions include:

- Additional quantum gate operations.
- Improved numerical precision.
- Optimization of FPGA resource utilization.
- Support for larger quantum circuits.
- Parallel processing of independent quantum operations.
- Improved execution throughput.
- Extended hardware performance analysis.

## Conclusion

This work explores the application of reconfigurable FPGA technology to classical quantum circuit simulation.

By mapping existing quantum circuit simulation operations onto a configurable, application-specific hardware architecture, the project demonstrates the integration of RTL design, fixed-point computation, software-based functional verification, and FPGA implementation.

The primary outcome is an engineering-oriented hardware implementation and evaluation of quantum circuit simulation functionality rather than a new quantum algorithm.

---

**Technologies:** Verilog HDL · FPGA · Xilinx Vivado · Artix-7 · Python · UART · Fixed-Point Arithmetic · Quantum Circuit Simulation
