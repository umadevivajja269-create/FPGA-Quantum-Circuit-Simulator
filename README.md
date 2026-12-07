# FPGA-Based Accelerator for Quantum Circuit Simulation

**A Configurable, Application-Specific FPGA Architecture for Quantum Circuit Simulation**

An FPGA-based hardware accelerator for executing quantum circuit simulation operations using Verilog RTL on the Xilinx Basys 3 development board. The project implements selected quantum gates through a configurable hardware architecture, with a Python reference model for functional verification and a UART-based graphical user interface for circuit configuration and hardware interaction.

---

## 1. Project Overview

Quantum circuit simulation involves representing the state of a quantum system and applying quantum gate operations to determine how that state evolves.

Software-based simulators typically perform these operations using processor-based computation. This project explores an alternative approach by mapping selected quantum circuit simulation operations into a dedicated FPGA-based hardware architecture.

The design uses Verilog RTL to implement quantum-state processing and supported gate operations. A Python reference model provides expected simulation results, while a UART-based graphical user interface enables users to configure circuits, communicate with the FPGA, and observe the computed outputs.

The primary objective is to demonstrate the hardware realization of existing quantum circuit simulation operations using a configurable FPGA architecture.

## 2. Problem Definition

Quantum circuit simulation requires repeated mathematical operations on quantum-state amplitudes as different quantum gates are applied.

In conventional software-based simulation, these operations are executed through processor instructions and software-managed data structures.

This project investigates how selected quantum simulation operations can be mapped into dedicated digital hardware using Verilog RTL.

The proposed architecture focuses on:

- Representing quantum states using state-vector amplitudes.
- Executing supported quantum gate operations in hardware.
- Updating quantum-state amplitudes after each operation.
- Calculating measurement probabilities.
- Verifying hardware functionality against a Python reference model.
- Evaluating FPGA implementation characteristics, including execution cycles and resource utilization.

## 3. Project Objectives

- Design a configurable FPGA architecture for quantum circuit simulation.
- Implement selected quantum gate operations using Verilog RTL.
- Support quantum systems containing 1 to 4 qubits.
- Represent quantum-state amplitudes using signed fixed-point arithmetic.
- Develop a Python reference model for functional verification.
- Establish UART communication between the FPGA and Python GUI.
- Display computed amplitudes and probabilities.
- Evaluate hardware execution cycles and FPGA resource utilization.

## 4. Technical Contributions

The major technical contributions of this project include:

1. **Configurable Quantum-State Processing:** A hardware architecture designed to process state-vector representations for different supported qubit configurations.

2. **RTL-Based Gate Implementation:** Hardware realization of selected quantum operations, including Hadamard, Pauli-X, Phase, S†, and CNOT gates.

3. **Fixed-Point Numerical Representation:** Use of signed Q2.14 fixed-point representation for quantum-state amplitude calculations.

4. **Reference-Model-Based Verification:** Comparison of FPGA simulation results with an independently developed Python reference model.

5. **UART-Based Hardware Interaction:** Communication between the FPGA and a Python GUI for circuit configuration and result retrieval.

6. **Implementation Evaluation:** Analysis of FPGA resource utilization and execution-cycle measurements.

## 5. System Architecture

The system consists of three major components:

- **Python GUI and Reference Model:** Provides circuit configuration, expected-result generation, and result visualization.
- **FPGA Hardware Architecture:** Processes quantum-state information and executes the supported gate operations.
- **UART Communication Interface:** Transfers circuit configuration and computed results between the Python application and FPGA.

### Architecture Diagram

![FPGA-Based Quantum Circuit Simulation Architecture](image/architecture.png)

### Overall Processing Flow

1. The user selects the number of qubits and configures the quantum circuit through the Python GUI.
2. The circuit configuration and gate instructions are transferred to the FPGA through UART.
3. The FPGA receives and decodes the configuration data.
4. The initial quantum state is represented using a state vector.
5. The selected quantum gate operations are executed by the RTL processing architecture.
6. The updated quantum-state amplitudes are stored and processed.
7. Measurement probabilities are calculated from the resulting amplitudes.
8. The computed results are transmitted back to the Python GUI.
9. The Python reference model provides expected results for functional comparison.

## 6. Quantum Circuit Processing: What Does the FPGA Actually Compute?

The main computation performed by the FPGA is the transformation of a quantum-state vector when quantum gate operations are applied.

A quantum state is represented using complex-valued probability amplitudes.

For a system containing N qubits, the state vector contains 2^N complex amplitudes.

For example:

- 1 qubit requires 2 complex amplitudes.
- 2 qubits require 4 complex amplitudes.
- 3 qubits require 8 complex amplitudes.
- 4 qubits require 16 complex amplitudes.

Each gate operation transforms the current state vector into an updated state vector.

### Actual Hardware Processing Sequence

**Step 1 – Circuit Configuration**

The user specifies the number of qubits, initial state, and gate sequence using the Python GUI.

**Step 2 – UART Data Reception**

The FPGA receives the configuration and gate instructions through its UART communication interface.

**Step 3 – State Initialization**

The FPGA initializes the state-vector representation according to the selected initial quantum state.

**Step 4 – Quantum Gate Execution**

The RTL architecture identifies the selected gate operation and performs the corresponding amplitude transformation.

**Step 5 – State Update**

The resulting real and imaginary amplitude components are updated in the hardware state representation.

**Step 6 – Probability Calculation**

The FPGA calculates the probability associated with each computational basis state.

Probability = (Real Amplitude × Real Amplitude) + (Imaginary Amplitude × Imaginary Amplitude)

**Step 7 – Result Transmission**

The resulting amplitudes and probabilities are transferred to the Python GUI through UART.

### Example 1: Single-Qubit Hadamard Gate

**Objective:** Demonstrate how the FPGA transforms a single-qubit state using a Hadamard gate.

**Input Configuration**

- Number of qubits: 1
- Initial state: |0⟩
- Gate operation: Hadamard (H)

**Initial State**

The initial state vector is:

`[1, 0]`

This represents the quantum state |0⟩.

**Hadamard Gate Operation**

The Hadamard gate transforms the input state using the following matrix:

`H = (1/sqrt(2)) × [[1, 1], [1, -1]]`

The FPGA applies this transformation to the input state vector.

**Expected Output**

`[0.7071, 0.7071]`

The resulting quantum state is:

`(|0⟩ + |1⟩) / sqrt(2)`

**Expected Measurement Probabilities**

| Basis State | Probability |
|---|---:|
| |0⟩ | 0.5 |
| |1⟩ | 0.5 |

**Hardware Computation**

The FPGA performs the Hadamard transformation using the implemented RTL arithmetic datapath and updates the state-vector amplitudes.

This example demonstrates how a gate operation changes the quantum-state representation.

### Example 2: Two-Qubit Circuit Using Hadamard (H) and Pauli-X (X) Gates

**Objective:** Demonstrate how the FPGA processes a two-qubit quantum state by applying Hadamard and Pauli-X gate operations sequentially.

**Input Configuration**

- Number of qubits: 2
- Initial state: |00⟩
- First operation: Hadamard (H) on Qubit 0
- Second operation: Pauli-X (X) on Qubit 1

**Initial State Vector**

Using the basis ordering |00⟩, |01⟩, |10⟩, |11⟩:

`[1, 0, 0, 0]`

**Operation 1 – Hadamard Gate on Qubit 0**

The Hadamard gate creates a superposition by transforming the state of the selected qubit.

After applying H to Qubit 0, the expected state becomes:

`(|00⟩ + |10⟩) / sqrt(2)`

State vector:

`[0.7071, 0, 0.7071, 0]`

**Operation 2 – Pauli-X Gate on Qubit 1**

The Pauli-X gate flips the selected qubit:

- Qubit value 0 changes to 1.
- Qubit value 1 changes to 0.

After applying X to Qubit 1, the expected final state becomes:

`(|01⟩ + |11⟩) / sqrt(2)`

Final state vector:

`[0, 0.7071, 0, 0.7071]`

**Expected Measurement Probabilities**

| Basis State | Probability |
|---|---:|
| |00⟩ | 0 |
| |01⟩ | 0.5 |
| |10⟩ | 0 |
| |11⟩ | 0.5 |

**Hardware Computation**

The FPGA performs the following operations:

1. Initializes the two-qubit state vector.
2. Identifies the Hadamard gate instruction and applies the transformation to Qubit 0.
3. Updates the corresponding state-vector amplitudes.
4. Identifies the Pauli-X gate instruction and flips Qubit 1.
5. Updates the final state-vector representation.
6. Calculates the measurement probabilities.
7. Transfers the resulting amplitudes and probabilities to the Python GUI through UART.

This example demonstrates sequential execution of two different quantum gate operations on a two-qubit state using the FPGA architecture.

*Note: The examples describe expected mathematical behavior. Confirm the RTL's qubit-index convention, supported gate configurations, and fixed-point results before presenting them as verified hardware test cases.*

## 7. Hardware Architecture

The FPGA hardware architecture is designed to process quantum-state information and execute the supported gate operations.

The main hardware functions include:

- **Configuration Reception:** Receives circuit configuration and gate instructions.
- **Control and Sequencing:** Coordinates the execution of the configured operations.
- **State Initialization:** Establishes the initial state-vector values.
- **Quantum Gate Processing:** Performs the selected gate transformations.
- **Amplitude Storage:** Maintains the updated quantum-state amplitude representation.
- **Probability Calculation:** Computes the probabilities from the resulting complex amplitudes.
- **UART Communication:** Transfers the computed results to the external Python application.

The architecture is designed to support configurable quantum-state processing for up to four qubits.

## 8. Supported Quantum Operations

The proposed architecture includes the following quantum gate operations:

| Gate | Name | Function |
|---|---|---|
| H | Hadamard | Creates superposition by transforming quantum-state amplitudes |
| X | Pauli-X | Flips the computational basis state |
| S | Phase | Applies a phase transformation |
| SDG | S-Dagger | Applies the inverse S-phase transformation |
| CNOT | Controlled-NOT | Flips the target qubit when the control qubit is 1 |

These operations are used to demonstrate the hardware execution of selected quantum circuit simulation functions.

## 9. Numerical Representation

Quantum-state amplitudes are complex numbers containing real and imaginary components.

The project uses signed fixed-point Q2.14 representation for numerical processing.

Fixed-point arithmetic provides a hardware-oriented representation for performing arithmetic operations without requiring floating-point processing.

The representation is used for:

- Storing real amplitude components.
- Storing imaginary amplitude components.
- Performing supported gate transformations.
- Updating state-vector values.
- Calculating measurement probabilities.

The fixed-point representation introduces finite numerical precision. Therefore, small differences may occur between Python floating-point reference results and FPGA fixed-point results.

## 10. Hardware and Software Environment

### Hardware Platform

| Parameter | Specification |
|---|---|
| FPGA Development Board | Digilent Basys 3 |
| FPGA Device | Xilinx Artix-7 XC7A35T |
| System Clock | 100 MHz |
| Hardware Description Language | Verilog RTL |
| Communication Interface | UART |

### Software Environment

| Tool | Purpose |
|---|---|
| Xilinx Vivado 2023.2 | RTL design, simulation, synthesis, and implementation |
| Python | Reference model and GUI development |
| UART Interface | FPGA-to-PC communication |
| Verilog Testbench | Functional verification |

## 11. Hardware Interaction

The project provides a Python-based graphical interface for interacting with the FPGA.

The GUI supports:

- Selecting the number of qubits.
- Configuring the initial quantum state.
- Selecting supported quantum gate operations.
- Sending circuit configuration to the FPGA.
- Receiving computed hardware results.
- Displaying real and imaginary amplitudes.
- Displaying measurement probabilities.
- Comparing FPGA outputs with Python reference results.

The UART interface provides the communication link between the Python application and the FPGA board.

The Basys 3 board also provides physical switches, buttons, and LEDs for manual hardware interaction where supported by the implemented RTL design.

## 12. Verification and Performance Evaluation

Functional verification is performed using a Python reference model.

The reference model calculates the expected quantum-state transformations using software-based numerical operations.

The FPGA simulation or hardware results can then be compared against the reference outputs.

### Verification Parameters

- Initial quantum-state representation.
- Selected gate operation.
- Real amplitude values.
- Imaginary amplitude values.
- Measurement probabilities.
- Final state-vector representation.

### Performance Evaluation

| Metric | Description |
|---|---|
| Execution Cycles | Number of clock cycles required for the measured FPGA operation |
| FPGA Execution Time | Time derived from measured clock cycles and clock frequency |
| LUT Utilization | Number of Look-Up Tables used |
| Flip-Flop Utilization | Number of FPGA registers used |
| BRAM Utilization | Block RAM resources used, if applicable |
| Functional Accuracy | Agreement between FPGA results and Python reference results |

### Execution-Time Calculation

FPGA Execution Time = Number of Clock Cycles / Clock Frequency

For the 100 MHz system clock:

Clock Period = 1 / 100 MHz = 10 ns

The measured execution-cycle count can therefore be used to calculate the corresponding execution time.

## 13. Results and Comparison

The project evaluates the FPGA implementation against the Python reference model in terms of functional behavior and execution characteristics.

The comparison focuses on:

- Quantum-state amplitude outputs.
- Measurement probability outputs.
- Functional agreement.
- Execution time.
- Hardware resource utilization.

### Comparison Table

![FPGA and Python Performance Comparison Table](conclusion/comparison_table.png)

### Performance Comparison Graph

![FPGA and Python Performance Comparison Graph](conclusion/comparison_graph.png)

### Speedup Analysis

Speedup = Python Execution Time / FPGA Execution Time

Time Reduction (%) = [(Python Execution Time - FPGA Execution Time) / Python Execution Time] × 100

The performance comparison should use measured execution times under clearly defined and equivalent test conditions. No speedup or performance advantage is assumed without experimental measurements.

## 14. FPGA Implementation Flow

The FPGA implementation follows a standard RTL development and implementation process.

1. **RTL Design:** Develop Verilog modules for quantum-state processing and supported gate operations.
2. **Testbench Development:** Create simulation testbenches to verify the RTL functionality.
3. **Behavioral Simulation:** Validate the expected state transformations.
4. **Synthesis:** Convert the RTL design into a hardware representation.
5. **Implementation:** Perform FPGA placement and routing.
6. **Bitstream Generation:** Generate the FPGA programming file.
7. **Hardware Programming:** Configure the Basys 3 FPGA board.
8. **Hardware Interaction:** Communicate with the FPGA through the Python GUI and UART interface.
9. **Result Evaluation:** Compare the computed results and analyze implementation metrics.

## 15. Project Repository Structure

The repository is organized into the following directories:



## 16. Project Status

The project focuses on the RTL design and FPGA implementation of selected quantum circuit simulation operations.

The architecture integrates:

- Configurable quantum-state processing.
- Selected quantum gate operations.
- Fixed-point numerical representation.
- Python-based reference verification.
- UART-based FPGA interaction.
- FPGA implementation and performance evaluation.

The supported functionality and evaluation results are documented according to the implemented design and available simulation or hardware measurements.

## 17. Future Development

Potential extensions to this architecture include:

- Supporting additional quantum gate operations.
- Increasing the supported number of qubits.
- Optimizing the state-vector processing datapath.
- Exploring parallel gate-processing architectures.
- Improving fixed-point numerical precision.
- Evaluating resource-efficient memory architectures.
- Extending the verification environment.
- Investigating hardware acceleration for larger quantum simulation workloads.

## 18. Conclusion

This project demonstrates the design and implementation of a configurable FPGA-based architecture for quantum circuit simulation using Verilog RTL.

By mapping selected quantum gate operations into dedicated digital hardware, the project explores an alternative to conventional software-based quantum-state processing.

The integration of a Python reference model enables functional verification, while the UART-based graphical interface provides a practical method for configuring circuits and observing FPGA results.

The project combines digital design, fixed-point arithmetic, quantum-state representation, RTL verification, FPGA implementation, and hardware-software communication into a unified application-specific hardware architecture.

## 19. Technologies Used

- Verilog RTL
- Xilinx Vivado 2023.2
- Digilent Basys 3 FPGA
- Xilinx Artix-7 FPGA
- Python
- UART Communication
- Fixed-Point Arithmetic
- Quantum Circuit Simulation
- FPGA Synthesis and Implementation

---

**Project:** FPGA-Based Accelerator for Quantum Circuit Simulation  
**Platform:** Xilinx Basys 3 (Artix-7)  
**Design Language:** Verilog RTL  
**Verification:** Python Reference Model  
**Interface:** UART-Based Python GUI
