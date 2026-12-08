# FPGA-Based Accelerator for Quantum Circuit Simulation

**A Configurable, Application-Specific FPGA Architecture for Quantum Circuit Simulation**

An FPGA-based implementation of quantum circuit simulation operations using Verilog RTL on the Xilinx Basys 3 development board. The architecture processes quantum-state vectors, executes selected quantum gate operations, and calculates measurement probabilities. A Python reference model supports functional verification, while a UART-based graphical interface enables circuit configuration and FPGA interaction.

---

## 1. Project Overview

Quantum circuit simulation involves representing a quantum system as a state vector and applying quantum gates to determine its state evolution.

This project explores the hardware realization of selected quantum simulation operations using a configurable FPGA architecture. Instead of relying entirely on software-based computation, the design maps quantum-state processing and gate transformations into dedicated RTL hardware.

The system integrates three major elements:

- **FPGA Hardware:** Executes quantum-state transformations using Verilog RTL.
- **Python Reference Model:** Calculates expected results for functional verification.
- **UART-Based GUI:** Provides circuit configuration, hardware communication, and result visualization.

The architecture supports configurable quantum circuits containing 1 to 4 qubits.

## 2. Problem Statement and Proposed Solution

Quantum circuit simulation requires mathematical transformations of complex-valued state amplitudes whenever quantum gates are applied.

In conventional software simulation, these operations are performed using processor-based numerical computation. This project investigates an application-specific hardware approach by implementing selected quantum simulation operations on an FPGA.

**Proposed solution:**

A configurable RTL architecture that initializes quantum states, processes supported gate instructions, updates state-vector amplitudes, and calculates measurement probabilities.

The implementation also includes Python-based reference verification and UART communication for external circuit configuration and result retrieval.

## 3. Key Design Specifications

| Parameter | Specification |
|---|---|
| FPGA Board | Digilent Basys 3 |
| FPGA Device | Xilinx Artix-7 XC7A35T |
| System Clock | 100 MHz |
| HDL | Verilog RTL |
| Development Tool | Xilinx Vivado 2023.2 |
| Supported Qubits | 1–4 |
| Numerical Representation | Signed Q2.14 fixed-point |
| Communication | UART |
| Reference Model | Python |
| User Interface | Python GUI |

### Supported Quantum Gates

| Gate | Operation | Purpose |
|---|---|---|
| H | Hadamard | Creates quantum superposition |
| X | Pauli-X | Flips a qubit state |
| S | Phase | Applies a phase transformation |
| SDG | S-Dagger | Applies the inverse S-phase transformation |
| CNOT | Controlled-NOT | Performs a controlled bit-flip operation |

*The supported gate list should reflect the operations actually implemented and verified in the RTL.*

## 4. System Architecture

The architecture connects the Python application to the FPGA through a UART communication interface.

### Architecture Diagram

![FPGA-Based Quantum Circuit Simulation Architecture](image/architecture.png)

### System-Level Operation

1. The user configures the quantum circuit through the Python GUI.
2. The application sends the qubit configuration and gate instructions to the FPGA.
3. The FPGA receives and decodes the instructions.
4. The hardware initializes the quantum-state representation.
5. The RTL datapath executes the selected gate operations.
6. Updated amplitudes and measurement probabilities are generated.
7. Results are transmitted to the Python application.
8. The Python reference model provides expected values for comparison.

## 5. Quantum-State Processing: What Does the FPGA Compute?

The central computation in this project is the transformation of a quantum-state vector through quantum gate operations.

A quantum state is represented using complex amplitudes. Each amplitude contains a real component and an imaginary component.

For N qubits, the state vector contains 2^N complex amplitudes.

| Number of Qubits | State-Vector Size |
|---:|---:|
| 1 | 2 |
| 2 | 4 |
| 3 | 8 |
| 4 | 16 |

For example, a two-qubit state is represented as:

`State Vector = [a0, a1, a2, a3]`

Each element represents the complex amplitude of a computational basis state.

### Hardware Computation Sequence

**1. State Initialization**

The FPGA initializes the state vector according to the selected input state.

**2. Gate Instruction Decoding**

The control logic identifies the selected gate and the qubit on which the operation must be performed.

**3. Amplitude Transformation**

The RTL datapath applies the corresponding gate transformation to the state-vector amplitudes.

**4. State Update**

The transformed real and imaginary components are stored as the updated state representation.

**5. Probability Calculation**

The probability of each computational basis state is calculated using:

`Probability = Real² + Imaginary²`

**6. Result Generation**

The resulting amplitudes and probabilities are made available for transmission to the Python GUI.

### Example 1 – Single-Qubit Hadamard Operation

<text></text>

**Input configuration**

- Qubits: 1
- Initial state: |0⟩
- Gate: H

**Initial state vector**

`[1, 0]`

**Gate transformation**

The Hadamard matrix is:

`H = (1/sqrt(2)) × [[1, 1], [1, -1]]`

Applying the gate to |0⟩ produces:

`(|0⟩ + |1⟩) / sqrt(2)`

**Expected output state vector**

`[0.7071, 0.7071]`

**Expected probabilities**

| Basis State | Probability |
|---|---:|
| |0⟩ | 0.5 |
| |1⟩ | 0.5 |

**What the FPGA computes:** The hardware transforms the initial amplitude representation into an equal superposition of the two computational basis states.

### Example 2 – Two-Qubit Circuit Using H and X Gates

**Objective:** Demonstrate sequential execution of two different gate operations on a two-qubit quantum state.

**Input configuration**

- Qubits: 2
- Initial state: |00⟩
- Operation 1: H on Qubit 0
- Operation 2: X on Qubit 1

For this example, the basis ordering is |00⟩, |01⟩, |10⟩, |11⟩, with Qubit 0 as the most significant bit.

**Initial state vector**

`[1, 0, 0, 0]`

**Operation 1 – Hadamard on Qubit 0**

The Hadamard operation creates superposition on the first qubit.

Expected intermediate state:

`(|00⟩ + |10⟩) / sqrt(2)`

Intermediate vector:

`[0.7071, 0, 0.7071, 0]`

**Operation 2 – Pauli-X on Qubit 1**

The Pauli-X operation flips the second qubit in each basis component.

Expected final state:

`(|01⟩ + |11⟩) / sqrt(2)`

Final state vector:

`[0, 0.7071, 0, 0.7071]`

**Expected measurement probabilities**

| Basis State | Probability |
|---|---:|
| |00⟩ | 0 |
| |01⟩ | 0.5 |
| |10⟩ | 0 |
| |11⟩ | 0.5 |

**What the FPGA computes:** The hardware first transforms the state vector using the Hadamard operation and then applies the Pauli-X transformation. The final amplitudes are used to calculate the measurement probabilities.

*Both examples describe expected mathematical behavior. Confirm the qubit-index convention, gate implementation, and fixed-point output values against the RTL before reporting them as verified hardware results.*

### Practical Process of Quantum Circuit Operation

The following diagram illustrates the practical workflow of quantum circuit operation, from molecular problem definition and state preparation to quantum circuit design, classical simulation, and energy estimation.

![Practical Process of Quantum Circuit Operation](./practical_example/quantum_circuit_process.png)

**Figure: Practical Process of Quantum Circuit Operation**

## 6. RTL Implementation and Numerical Representation

The quantum-state processing architecture is implemented using Verilog RTL.

The design uses signed Q2.14 fixed-point representation for numerical processing of quantum-state amplitudes.

The representation is used for:

- Real amplitude components.
- Imaginary amplitude components.
- Gate transformation arithmetic.
- State-vector updates.
- Probability calculations.

The fixed-point representation provides a hardware-oriented alternative to floating-point arithmetic. Its finite precision can introduce small numerical differences compared with the Python reference model.

The FPGA control and datapath coordinate the initialization, gate execution, state updates, and result generation.

## 7. Python GUI and UART Communication

A Python-based graphical interface provides an external control and observation layer for the FPGA design.

**GUI functionality**

- Configure the number of qubits.
- Select the initial quantum state.
- Configure supported gate operations.
- Send circuit instructions to the FPGA.
- Receive computed results.
- Display real and imaginary amplitudes.
- Display measurement probabilities.
- Compare hardware results with Python reference values.

**Communication flow**

`Python GUI → UART Transmission → FPGA Processing → UART Reception → Python GUI`

The Basys 3 switches, buttons, and LEDs can also be used for manual interaction where corresponding functions are implemented in the RTL design.

## 8. Functional Verification and Performance Evaluation

The Python reference model serves as an independent software-based reference for checking the quantum-state transformations.

The FPGA simulation or hardware outputs are compared with the expected Python results.

### Functional Verification Parameters

- Initial state-vector values.
- Selected quantum gate.
- Intermediate state-vector values.
- Final real and imaginary amplitudes.
- Measurement probabilities.
- Numerical differences between reference and hardware results.

### FPGA Implementation Metrics

| Metric | Evaluation |
|---|---|
| LUT Utilization | Logic resource consumption |
| Flip-Flop Utilization | Register resource consumption |
| BRAM Utilization | Block memory consumption, if applicable |
| Execution Cycles | Clock cycles required for the measured operation |
| Execution Time | Time calculated from measured clock cycles |
| Functional Accuracy | Agreement with Python reference results |

### Execution-Time Calculation

`FPGA Execution Time = Execution Cycles / Clock Frequency`

For a 100 MHz clock:

`Clock Period = 10 ns`

Performance comparisons should use equivalent workloads and clearly defined measurement boundaries.

## 9. Results and Performance Comparison

The project evaluates the FPGA implementation and Python reference model in terms of functional behavior and execution characteristics.

### Comparison Table

![FPGA and Python Performance Comparison Table](conclusion/comparison_table.png)

### Performance Comparison Graph

![FPGA and Python Performance Comparison Graph](conclusion/comparison_graph.png)

### Performance Metrics

`Speedup = Python Execution Time / FPGA Execution Time`

`Time Reduction (%) = [(Python Time - FPGA Time) / Python Time] × 100`

These metrics should be populated using actual measurements. The comparison should distinguish FPGA computation time from UART communication and complete application response time.

## 10. FPGA Development Flow

The design follows a standard FPGA development workflow:

1. RTL architecture development.
2. Verilog testbench development.
3. Behavioral simulation.
4. Functional verification.
5. RTL synthesis.
6. FPGA placement and routing.
7. Bitstream generation.
8. Basys 3 board programming.
9. Hardware communication and result evaluation.




## 12. Future Development

Potential extensions include:

- Additional quantum gate operations.
- Support for larger state-vector configurations.
- Optimization of fixed-point arithmetic.
- Improved state-vector memory organization.
- Exploration of parallel processing architectures.
- Enhanced verification and numerical accuracy analysis.
- Further FPGA resource and timing optimization.

## 13. Conclusion

This project demonstrates the hardware realization of selected quantum circuit simulation operations using a configurable FPGA architecture.

By implementing quantum-state transformations through Verilog RTL, the design explores the mapping of quantum simulation workloads into dedicated digital hardware.

The integration of fixed-point arithmetic, Python reference verification, and UART-based hardware interaction provides a complete hardware-software framework for configuring quantum circuits, processing state vectors, and evaluating implementation characteristics.

The project brings together digital system design, RTL development, quantum-state representation, hardware verification, and FPGA implementation in an application-specific accelerator architecture.

---

**Project:** FPGA-Based Accelerator for Quantum Circuit Simulation  
**Hardware Platform:** Xilinx Basys 3 – Artix-7 XC7A35T  
**Design Language:** Verilog RTL  
**Verification:** Python Reference Model  
**Communication:** UART  
**Development Tool:** Xilinx Vivado 2023.2
