# FPGA-Based Accelerator for Quantum Circuit Simulation

**A Configurable, Application-Specific FPGA Architecture for Quantum Circuit Simulation**

An FPGA-based hardware implementation of existing quantum circuit simulation operations using Verilog RTL on the Xilinx Basys 3 platform. The system integrates a Python reference model for functional verification and a UART-based graphical user interface (GUI) for circuit configuration and hardware interaction.

---

## Overview

Quantum circuit simulation involves representing quantum states using state vectors and applying quantum gate transformations to determine the resulting state of a circuit. These operations require repeated numerical computations, particularly as the number of qubits and gate operations increases.

This project investigates the hardware implementation of existing quantum circuit simulation operations using dedicated, application-specific FPGA hardware.

Rather than developing a new quantum algorithm, the work focuses on translating established quantum state transformations into a configurable RTL architecture. The design uses fixed-point arithmetic to process quantum state amplitudes and calculate the corresponding state probabilities.

A Python reference model provides a software-based verification platform, while a UART interface enables communication between the FPGA and a PC-based graphical user interface.

## Problem Definition

Conventional quantum circuit simulation is commonly performed through software running on classical computing platforms. The underlying operations involve repeated state-vector updates and complex-number arithmetic.

This project explores an alternative hardware implementation by mapping existing computational operations onto dedicated FPGA logic.

The objective is to investigate the feasibility and engineering trade-offs of FPGA-based quantum circuit simulation in terms of:

- Hardware architecture and RTL design.
- Numerical representation and accuracy.
- Execution latency and computational performance.
- FPGA resource utilization.
- Functional consistency with the Python reference model.

## Technical Contributions

The central contribution is the design and implementation of a configurable, application-specific FPGA architecture for quantum circuit simulation.

The work concentrates on the following engineering aspects:

- **Hardware Architecture:** Design of dedicated RTL modules for quantum state initialization, gate execution, state updates, and probability calculation.
- **Hardware Mapping:** Translation of existing quantum gate operations into FPGA-compatible digital logic.
- **Numerical Implementation:** Application of signed fixed-point Q2.14 arithmetic for quantum state representation and computation.
- **Hardware–Software Integration:** Integration of FPGA hardware with a Python reference model and UART-based GUI.
- **Verification and Evaluation:** Functional comparison against the Python reference model and evaluation of FPGA execution latency and resource utilization.

The research focuses on hardware implementation and architecture evaluation, rather than proposing new quantum algorithms or quantum computing principles.

## System Architecture

The system is organized into three interconnected components.

### 1. FPGA Processing Architecture

Implements configurable quantum circuit operations using Verilog RTL. It handles state initialization, instruction processing, quantum gate execution, state updates, and probability calculations.

### 2. Python Reference Model

Provides a software implementation of the supported quantum circuit operations. Its outputs are used as reference values for verifying FPGA computations.

### 3. Hardware–Software Integration and Verification

The hardware design is developed and evaluated using the Xilinx Vivado environment. A Python GUI communicates with the FPGA through UART for circuit configuration, execution control, and result retrieval.

### Architecture Diagram

![FPGA-Based Quantum Circuit Simulation Architecture](image/architecture.png)

*Figure 1. Overall system architecture and FPGA implementation flow.*

---

## Hardware Architecture

The RTL design is divided into functional hardware modules, each responsible for a specific processing operation.

| Module | Responsibility |
|---|---|
| Input Interface | Receives circuit configuration and input parameters |
| Circuit Controller | Coordinates circuit execution and control sequencing |
| Instruction Memory | Stores quantum gate instructions |
| Initial State Generator | Initializes the quantum state |
| State Memory | Stores quantum state amplitudes |
| Gate Processing Unit | Performs quantum gate transformations |
| State Update Logic | Updates the state vector after gate execution |
| Probability Calculation Unit | Calculates output-state probabilities |
| Output Interface | Provides computation results |

This modular architecture supports functional separation, verification, and future design extensions.

## Supported Quantum Operations

The architecture supports the following quantum gate operations.

| Gate | Operation | Description |
|---|---|---|
| H | Hadamard | Performs a superposition transformation |
| X | Pauli-X | Performs a bit-flip transformation |
| S | Phase | Applies a phase transformation |
| SDG | Inverse Phase | Applies the inverse phase transformation |
| CNOT | Controlled-NOT | Performs a conditional bit-flip operation |

The supported operations are implemented using Verilog RTL to perform transformations on the quantum state vector.

## Hardware and Software Environment

### Hardware Platform

| Parameter | Specification |
|---|---|
| Development Board | Digilent Basys 3 |
| FPGA Device | Xilinx Artix-7 XC7A35T |
| Clock Frequency | 100 MHz |
| Communication Interface | UART |
| Supported Qubits | 1–4 |

### Development Tools

| Tool | Purpose |
|---|---|
| Verilog HDL | Hardware description and RTL design |
| Xilinx Vivado 2023.2 | RTL simulation, synthesis, and implementation |
| Python | Reference model and GUI development |
| UART Serial Interface | PC-to-FPGA communication |

### Numerical Representation

The design uses signed fixed-point Q2.14 representation for quantum state amplitude processing.

Fixed-point arithmetic provides a hardware-oriented approach to numerical computation by representing values with a defined fractional precision.

The representation introduces quantization and rounding effects, which must be considered during functional verification and numerical comparison.

## Hardware Interaction

The implementation provides two methods of interacting with the FPGA hardware.

### Manual FPGA Interface

- Circuit configuration through Basys 3 switches and buttons.
- Hardware execution of configured quantum operations.
- Result indication through onboard LEDs.

### UART-Based Graphical User Interface

- Circuit configuration through a Python graphical interface.
- Serial communication between the PC and FPGA.
- Transmission of circuit configuration and execution commands.
- Execution of quantum circuit operations on the FPGA.
- Retrieval and display of computation results.

Both interfaces interact with the underlying quantum circuit processing architecture.

## Verification and Performance Evaluation

Functional verification is performed by comparing FPGA-generated results with the corresponding Python reference model outputs.

The evaluation considers the following parameters.

| Evaluation Parameter | Purpose |
|---|---|
| Functional Correctness | Verify the correct execution of quantum gate operations |
| Numerical Accuracy | Assess fixed-point computation accuracy |
| Reference Comparison | Compare FPGA and Python reference outputs |
| Execution Latency | Measure hardware execution cycles |
| Resource Utilization | Evaluate FPGA logic and memory usage |
| Timing Analysis | Examine the implemented design against timing requirements |

Performance results should be reported using actual Vivado implementation reports and measured hardware execution data.

## Results and Comparison

This section presents the comparison between the FPGA hardware implementation and the Python reference model. The comparison evaluates functional consistency and numerical accuracy.

### FPGA and Python Reference Model Comparison Table

The following table presents the comparison of quantum state outputs obtained from the FPGA implementation and Python reference model.

![FPGA and Python Reference Model Comparison Table](conclusion/comparison_table.png)

*Figure 2. Comparison of FPGA hardware outputs and Python reference model results.*

### Graphical Comparison

The following graph provides a visual comparison of the corresponding results generated by the FPGA implementation and Python reference model.

![FPGA and Python Reference Model Graphical Comparison](conclusion/comparison_graph.png)

*Figure 3. Graphical comparison of FPGA and Python reference model outputs.*

## Performance Metrics and Speedup Analysis

The computational performance of the FPGA architecture can be evaluated by comparing its execution time with that of the Python reference model.

### 1. FPGA Execution Time

The FPGA execution time is determined using the number of clock cycles required for computation and the operating clock frequency.

**FPGA Execution Time = Number of Clock Cycles / Clock Frequency**

Where:

- FPGA Execution Time = Hardware computation time in seconds.
- Number of Clock Cycles = Total clock cycles required for computation.
- Clock Frequency = Operating frequency of the FPGA.

For the Basys 3 platform:

**Clock Frequency = 100 MHz = 100,000,000 Hz**

### 2. Speedup Calculation

Speedup represents the ratio of Python execution time to FPGA execution time.

**Speedup = Python Execution Time / FPGA Execution Time**

Where:

- Python Execution Time = Time taken by the Python reference model.
- FPGA Execution Time = Time taken by FPGA hardware for computation.

### 3. Execution Time Reduction

The percentage reduction in execution time is calculated as follows:

**Time Reduction (%) = [(Python Execution Time − FPGA Execution Time) / Python Execution Time] × 100**

### 4. Performance Evaluation Parameters

| Metric | Description |
|---|---|
| Python Execution Time | Time taken by the Python reference model |
| FPGA Execution Cycles | Number of clock cycles required by FPGA hardware |
| FPGA Execution Time | Hardware computation time calculated using clock cycles and clock frequency |
| Speedup Ratio | Ratio of Python execution time to FPGA execution time |
| Time Reduction | Percentage reduction in execution time |

### 5. Measurement Considerations

A meaningful performance comparison requires equivalent quantum circuits and consistent measurement boundaries.

- Measure FPGA computation time separately from UART communication time.
- Measure Python computation time separately from GUI processing time.
- Use repeated measurements to obtain reliable results.
- Calculate speedup using experimentally measured execution times.
- Report hardware resource utilization separately from execution-time measurements.

**Note:** Actual speedup and execution-time reduction values should be reported only after experimental measurements. FPGA computation time should not include UART transfer or GUI processing overhead unless explicitly identified as end-to-end execution time.

## FPGA Implementation Flow

The design follows the standard FPGA development process:

1. RTL Architecture and Module Design
2. Functional RTL Simulation
3. Logic Synthesis
4. Technology Mapping
5. Placement and Routing
6. Static Timing Analysis
7. Bitstream Generation
8. FPGA Programming and Hardware Validation

This workflow establishes the transition from RTL development to FPGA hardware implementation.

## Project Repository Structure

The repository is organized into the following directories.



## Project Status

The project covers RTL architecture development, Python reference modelling, functional verification, UART-based GUI integration, and Basys 3 FPGA implementation.

The implemented architecture supports configurable quantum circuit execution and result retrieval through the available hardware interfaces.

## Future Development

Potential extensions include:

- Additional quantum gate operations.
- Improved numerical precision and fixed-point optimization.
- Optimization of FPGA resource utilization.
- Support for larger quantum circuit configurations.
- Parallel processing of independent quantum operations.
- Improved execution throughput.
- Extended hardware benchmarking and performance analysis.

## Conclusion

This work explores the application of reconfigurable FPGA technology to classical quantum circuit simulation.

By mapping existing quantum circuit simulation operations onto a configurable, application-specific hardware architecture, the project integrates modular RTL design, fixed-point numerical computation, software-based functional verification, and FPGA implementation.

The primary outcome is an engineering-oriented hardware implementation and evaluation of quantum circuit simulation functionality, rather than the development of a new quantum algorithm.

---

**Technologies:** Verilog HDL · FPGA · Xilinx Vivado · Artix-7 · Python · UART · Fixed-Point Arithmetic · RTL Design · Quantum Circuit Simulation
