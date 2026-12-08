# Design and Implementation of an FPGA-Based Accelerator for Quantum Circuit Simulation

**A Configurable, Application-Specific FPGA Architecture for Quantum Circuit Simulation**

## 1. Project Overview

Quantum computing uses quantum bits (qubits) and quantum gates to represent and process quantum information. Simulating quantum circuits on classical computers involves mathematical operations on complex-valued quantum-state vectors.

This project explores the hardware implementation of selected quantum circuit simulation operations using a configurable FPGA architecture.

The proposed design maps existing quantum-state initialization and gate-processing operations into dedicated hardware modules using Verilog RTL.

Rather than proposing a new quantum algorithm, this project focuses on the hardware realization, functional verification, numerical accuracy, execution latency, and FPGA resource evaluation of existing quantum circuit simulation operations.

The implementation is developed for the **Digilent Basys 3 FPGA development board**, featuring the Xilinx Artix-7 XC7A35T device.

## 2. Problem Statement

Quantum circuit simulation involves mathematical operations on complex-valued quantum-state vectors. Every quantum gate transforms the state vector according to its corresponding mathematical operation.

In conventional classical simulation, these transformations are performed using software-based numerical computation. This project investigates the implementation of selected quantum simulation operations using dedicated FPGA hardware.

The primary challenge is to design a configurable hardware architecture capable of initializing quantum states, processing gate instructions, updating state-vector amplitudes, and producing simulation results while maintaining numerical accuracy and efficient hardware utilization.

## 3. Project Objectives

The main objectives of this project are:

- To design a configurable FPGA architecture for quantum circuit simulation.
- To implement quantum-state initialization using Verilog RTL.
- To implement selected quantum gate operations in dedicated hardware modules.
- To represent complex-valued quantum amplitudes using fixed-point arithmetic.
- To develop a controller for sequential quantum gate execution.
- To implement switch-based circuit configuration using the Basys 3 board.
- To develop a Python GUI for circuit configuration and FPGA interaction.
- To establish UART communication between the FPGA and Python application.
- To develop a Python classical reference simulator for functional verification.
- To evaluate numerical accuracy, execution latency, and FPGA resource utilization.

## 4. Key Design Specifications

| Parameter | Specification |
|---|---|
| Project Type | B.Tech Major Project |
| FPGA Development Board | Digilent Basys 3 |
| FPGA Device | Xilinx Artix-7 XC7A35T |
| System Clock | 100 MHz |
| Hardware Description Language | Verilog RTL |
| Development Environment | Xilinx Vivado 2023.2 |
| FPGA Qubit Configuration | 1–4 qubits |
| Maximum Gate Instructions | 16 |
| Numerical Representation | Signed Q2.14 fixed-point |
| Data Width | 16 bits per real or imaginary component |
| Communication Interface | UART |
| Reference Simulator | Python |
| Graphical User Interface | Python Tkinter |

### 4.1 Supported Quantum Gates

The hardware architecture supports the following quantum gate operations:

| Gate | Operation | Description |
|---|---|---|
| H | Hadamard | Creates quantum superposition |
| X | Pauli-X | Performs a qubit bit-flip operation |
| S | Phase | Applies a phase transformation |
| SDG | S-Dagger | Applies the inverse S-phase transformation |
| CNOT | Controlled-NOT | Performs a conditional bit-flip operation |

These gate operations are applied according to the instructions provided by the user.

## 5. System Architecture

The proposed system integrates FPGA hardware, a Python classical reference simulator, and a Python GUI with UART communication.

The FPGA performs the quantum-state processing operations. The Python reference simulator generates software-based expected results for verification. The GUI provides an interface for configuring circuits and communicating with the FPGA.

### 5.1 Overall Architecture Diagram

![FPGA-Based Quantum Circuit Simulation Architecture](image/architecture.png)

**Figure 1. Overall Architecture of the FPGA-Based Quantum Circuit Simulator**



### 5.2 Main System Components

**FPGA Hardware Accelerator**

The FPGA contains the RTL modules responsible for quantum-state initialization, gate instruction processing, state-vector transformation, and result generation.

**Python Classical Reference Simulator**

The Python reference simulator performs the corresponding supported quantum gate operations using classical software computation. Its results are used as reference values for checking the FPGA implementation.

**Python GUI and UART Interface**

The graphical interface allows users to configure quantum circuits, transmit gate instructions to the FPGA, receive calculated results, and visualize the available output information.

### 5.3 Overall Working Sequence

1. The user configures the quantum circuit through Method A or Method B.
2. The circuit configuration and gate instructions are provided to the FPGA.
3. The FPGA receives and processes the input instructions.
4. The initial quantum state is generated.
5. The controller manages the execution of the gate instructions.
6. The gate processing unit performs the corresponding state transformations.
7. The updated state-vector amplitudes are stored and made available as output.
8. Results are displayed through the selected interface.
9. The Python reference simulator provides expected results for functional comparison.

## 6. Quantum-State Representation and Processing

Quantum circuit simulation represents the state of a quantum system using a mathematical state vector.

A single qubit can be represented as a combination of two computational basis states, |0⟩ and |1⟩, with complex-valued amplitudes.

The general representation is:

```text
|ψ⟩ = α|0⟩ + β|1⟩
```

Where:

- α represents the complex amplitude of state |0⟩.
- β represents the complex amplitude of state |1⟩.
- The squared magnitude of each amplitude determines its measurement probability.

For a system containing N qubits, the number of state-vector amplitudes is 2^N.

| Number of Qubits | Number of State Amplitudes |
|---:|---:|
| 1 | 2 |
| 2 | 4 |
| 3 | 8 |
| 4 | 16 |

The FPGA implementation supports up to four qubits and therefore processes a maximum of sixteen state amplitudes.

### 6.1 State Initialization

The initial state generator initializes the state vector according to the selected number of qubits and initial basis state.

For example, a two-qubit system initialized to `|00⟩` has the state vector:

```text
[1, 0, 0, 0]
```

The initial amplitude is assigned to the selected basis state, while the remaining amplitudes are initialized to zero.

### 6.2 Gate Instruction Processing

Each gate instruction specifies the gate type and the associated target qubit. For controlled operations such as CNOT, a control qubit is also specified.

The instruction memory stores the configured operations, while the controller manages their sequential execution.

### 6.3 State-Vector Transformation

The gate processing unit performs the mathematical transformation associated with each supported gate.

After every gate operation, the corresponding state amplitudes are updated. The resulting state vector becomes the input for the next gate operation.

### 6.4 Measurement Probability Calculation

The probability of measuring a computational basis state is calculated from the corresponding complex amplitude.

```text
Probability = Real² + Imaginary²
```

For an ideal normalized quantum state, the sum of the probabilities of all computational basis states is equal to one. Small differences may occur in hardware results due to fixed-point rounding and finite numerical precision.

## 7. Quantum Circuit Operation Examples

The following examples illustrate the expected mathematical behavior of the supported quantum gate operations.

### 7.1 Example 1 – Single-Qubit Hadamard Operation

**Input Configuration**

- Number of qubits: 1
- Initial state: `|0⟩`
- Gate operation: Hadamard (H)

**Initial State Vector**

```text
[1, 0]
```

The Hadamard gate is represented by the following matrix:

```text
              1     1
H = 1/sqrt(2) *
              1    -1
```

Applying the Hadamard operation to the initial state produces:

```text
(|0⟩ + |1⟩) / sqrt(2)
```

**Expected Final State Vector**

```text
[0.7071, 0.7071]
```

**Expected Measurement Probabilities**

| Basis State | Probability |
|---|---:|
| `|0⟩` | 0.5 |
| `|1⟩` | 0.5 |

This operation demonstrates the generation of an equal superposition of the two computational basis states.

### 7.2 Example 2 – Two-Qubit Circuit Using H and X Gates

**Objective:** Demonstrate sequential execution of two different quantum gate operations.

**Input Configuration**

- Number of qubits: 2
- Initial state: `|00⟩`
- Operation 1: H on Qubit 0
- Operation 2: X on Qubit 1

For this mathematical example, the basis ordering is `|00⟩`, `|01⟩`, `|10⟩`, `|11⟩`, with Qubit 0 as the most significant bit.

**Initial State Vector**

```text
[1, 0, 0, 0]
```

**Operation 1 – Hadamard on Qubit 0**

The Hadamard operation creates superposition on the first qubit.

Expected intermediate state:

```text
(|00⟩ + |10⟩) / sqrt(2)
```

Intermediate state vector:

```text
[0.7071, 0, 0.7071, 0]
```

**Operation 2 – Pauli-X on Qubit 1**

The Pauli-X operation flips the second qubit in each basis component.

Expected final state:

```text
(|01⟩ + |11⟩) / sqrt(2)
```

Final state vector:

```text
[0, 0.7071, 0, 0.7071]
```

**Expected Measurement Probabilities**

| Basis State | Probability |
|---|---:|
| `|00⟩` | 0 |
| `|01⟩` | 0.5 |
| `|10⟩` | 0 |
| `|11⟩` | 0.5 |

This example demonstrates how the FPGA datapath processes multiple gate instructions sequentially to generate the final quantum-state representation.

*Note: These examples describe expected mathematical behavior. The qubit-index convention and numerical outputs must be consistent with the actual RTL implementation before these examples are presented as verified hardware results.*

### 7.3 Practical Process of Quantum Circuit Operation

The following figure illustrates a broader practical workflow of quantum circuit operation, including problem definition, state preparation, circuit design, classical simulation, and result estimation.

![Practical Process of Quantum Circuit Operation](practical_example/quantum_circuit_process.png)

**Figure 2. Practical Process of Quantum Circuit Operation**



## 8. RTL Architecture and Hardware Implementation

The FPGA accelerator is implemented using Verilog RTL and organized into functional hardware modules.

Each module performs a specific operation within the overall quantum circuit simulation architecture.

### 8.1 Main RTL Modules

| RTL Module | Function |
|---|---|
| `quantum_calculator_top` | Integrates the main quantum calculation modules |
| `input_interface` | Handles circuit configuration inputs |
| `initial_state_generator` | Generates the initial quantum state |
| `instruction_memory` | Stores quantum gate instructions |
| `state_memory` | Stores quantum-state amplitudes |
| `circuit_controller` | Controls the circuit execution sequence |
| `gate_processing_unit` | Performs supported quantum gate transformations |
| `quantum_uart_bridge` | Interfaces the calculation system with UART communication |
| `uart_rx` | Receives serial communication data |
| `uart_tx` | Transmits serial communication data |
| `basys3_quantum_top` | Connects the design to the Basys 3 board |

### 8.2 Fixed-Point Numerical Representation

The hardware design uses signed Q2.14 fixed-point arithmetic to represent quantum-state amplitudes.

| Parameter | Value |
|---|---:|
| Data Width | 16 bits |
| Fractional Bits | 14 |
| Fixed-Point Format | Q2.14 |
| Scaling Factor | 16384 |
| Hadamard Coefficient | Approximately 11585 |

The Hadamard coefficient is represented using the fixed-point approximation:

```text
1/sqrt(2) × 16384 ≈ 11585
```

Each complex amplitude contains a real component and an imaginary component. Both components are represented using 16-bit signed fixed-point values.

Fixed-point arithmetic provides a hardware-oriented method for performing numerical operations in the FPGA. Small differences from ideal floating-point results may occur due to rounding and finite precision.

## 9. Method A – Switch-Based FPGA Operation

Method A demonstrates direct interaction with the quantum circuit simulator through the Basys 3 FPGA development board.

The user configures the circuit using the onboard switches and buttons.

### 9.1 Working Procedure

1. Select the number of qubits using the switches.
2. Configure the initial quantum state.
3. Select the number of gate instructions.
4. Enter the required gate information.
5. Load the circuit instructions.
6. Start the execution process.
7. Observe the available output information through the LEDs.

### 9.2 Hardware Interface

The Basys 3 switches and push buttons provide the circuit configuration and control inputs. The LED interface displays the output information supported by the hardware design.

Method A demonstrates the direct operation of the FPGA accelerator without requiring an external graphical interface.

## 10. Method B – Python GUI with UART Communication

Method B provides a graphical interface for configuring quantum circuits and interacting with the FPGA hardware.

The GUI is developed using Python and Tkinter.

### 10.1 GUI Functionalities

- Configure the number of qubits.
- Select the initial quantum state.
- Add supported quantum gate operations.
- Specify target and control qubits where required.
- Send gate instructions to the FPGA.
- Receive FPGA-generated results.
- Display real and imaginary amplitude components.
- Display available measurement probabilities.
- View the execution information returned by the hardware.

### 10.2 UART Communication Process

The Python GUI communicates with the FPGA using a serial UART interface.

The communication sequence is:

```text
Python GUI
    |
    v
UART Transmission
    |
    v
FPGA Processing
    |
    v
UART Reception
    |
    v
Python GUI Result Display
```

The GUI sends the circuit configuration and gate instructions to the FPGA. The hardware processes the instructions and returns the calculated results through UART.

The GUI then displays the received information for observation and verification.

**Communication Configuration:** 115200 baud rate.

### 10.3 Method A and Method B Comparison

| Feature | Method A | Method B |
|---|---|---|
| Input Interface | Basys 3 switches and buttons | Python GUI |
| Circuit Configuration | Manual board input | Graphical configuration |
| Communication | Direct hardware interface | UART serial communication |
| Execution | FPGA hardware | FPGA hardware |
| Output | LEDs | Python GUI |
| External Computer Interface | Not required for normal operation | Required |

Both methods use the FPGA hardware to perform the supported quantum circuit simulation operations.

## 11. Python Classical Reference Simulator

A separate Python-based classical quantum circuit simulator is developed to provide reference results for functional verification.

The reference model performs the corresponding supported quantum gate operations using software-based numerical computation.

### 11.1 Main Functions

- Initialize quantum-state vectors.
- Execute supported quantum gate operations.
- Update complex-valued state amplitudes.
- Calculate measurement probabilities.
- Generate expected final state vectors.
- Provide reference results for FPGA verification.

### 11.2 Verification Approach

The FPGA implementation and Python reference model are evaluated using equivalent circuit configurations.

The comparison considers:

- Number of qubits.
- Initial quantum state.
- Gate sequence.
- Final real amplitude values.
- Final imaginary amplitude values.
- Measurement probabilities.
- Numerical differences between the implementations.

The Python reference simulator is used as an independent software reference. The FPGA RTL remains responsible for performing the hardware calculations.

## 12. Functional Verification and Testing

The design is verified through RTL simulation, Python reference comparison, and physical FPGA hardware testing.

### 12.1 Verification Stages

| Verification Stage | Purpose |
|---|---|
| Module-Level Simulation | Checks individual RTL module functionality |
| Integrated RTL Simulation | Checks the complete calculation sequence |
| Python Reference Comparison | Evaluates numerical agreement |
| Basys 3 Hardware Testing | Demonstrates operation on the physical FPGA |
| Method B GUI Testing | Checks UART communication and result display |

### 12.2 Test Cases

The test cases evaluate different aspects of the quantum circuit simulation architecture.

| Test Category | Verification Objective |
|---|---|
| Initial State Generation | Checks correct state initialization |
| Hadamard Operation | Checks superposition generation |
| Pauli-X Operation | Checks basis-state transformation |
| Phase Operations | Checks S and SDG gate functionality |
| CNOT Operation | Checks controlled state transformation |
| Sequential Gate Execution | Checks multiple gate instructions |
| UART Communication | Checks instruction transmission and result reception |
| Hardware Operation | Checks FPGA behavior on the Basys 3 board |

The actual test-case configurations, waveforms, and hardware observations are maintained in the project results directory.

## 13. Performance Analysis and Resource Evaluation

The project evaluates the FPGA implementation using execution characteristics, numerical accuracy, and hardware resource utilization.

### 13.1 Performance Parameters

| Parameter | Evaluation |
|---|---|
| Execution Cycles | Number of clock cycles required for circuit execution |
| Execution Latency | FPGA calculation time |
| Numerical Accuracy | Difference between FPGA and Python reference results |
| LUT Utilization | Lookup-table resource consumption |
| Flip-Flop Utilization | Register resource consumption |
| BRAM Utilization | Block memory resource consumption |
| DSP Utilization | Digital signal processing resource consumption, where applicable |

### 13.2 Execution-Time Calculation

The Basys 3 design operates using a 100 MHz system clock.

```text
Clock Period = 1 / 100 MHz
             = 10 ns
```

FPGA execution time is calculated as:

```text
Execution Time = Execution Cycles × Clock Period
```

For example, if an operation takes 20 clock cycles:

```text
Execution Time = 20 × 10 ns
               = 200 ns
```

The Python reference execution time and FPGA calculation time are measured separately.

UART communication time and GUI response time are distinguished from the FPGA's internal calculation latency.

### 13.3 Performance Comparison Table

![FPGA and Python Performance Comparison Table](conclusion/comparison_table.png)

**Figure 3. Performance Comparison Between FPGA and Python Reference Implementation**



### 13.4 Performance Comparison Graph

![FPGA and Python Performance Comparison Graph](conclusion/comparison_graph.png)

**Figure 4. Graphical Performance Comparison**



### 13.5 Performance Metrics

```text
Speedup = Python Execution Time / FPGA Execution Time
```

```text
Time Reduction (%) =
((Python Time - FPGA Time) / Python Time) × 100
```

The performance comparison should be based on measured results using equivalent workloads and clearly defined timing boundaries.

Actual FPGA resource utilization values should be added from the Vivado implementation reports.

## 14. FPGA Development Flow

The implementation follows a structured FPGA development and verification process.

1. RTL architecture design.
2. Verilog module development.
3. Testbench development.
4. Behavioral simulation.
5. Functional verification.
6. RTL synthesis.
7. FPGA implementation and routing.
8. Timing and resource analysis.
9. Bitstream generation.
10. Basys 3 hardware programming.
11. Hardware testing and result evaluation.

## 15. Project Demonstration Videos

The project demonstrations illustrate the software reference model, RTL simulation, FPGA hardware implementation, and graphical interface operation.

The demonstration collection includes:

1. Python Classical Reference Simulation.
2. Vivado RTL Simulation.
3. FPGA Hardware Implementation.
4. Basys 3 Board Control Demonstration.
5. Quantum Circuit Test Case Demonstrations.
6. Python GUI and UART Communication.

**Project Demonstration Videos:** https://drive.google.com/drive/folders/12Nd8u-PiVg7SdEVIUfg1qxI_XmFUeZWW?usp=sharing.

## 16. Future Enhancements

The architecture provides a foundation for further investigation into FPGA-based quantum circuit simulation.

Potential enhancements include:

- Support for a larger number of qubits.
- Additional quantum gate operations.
- Improved fixed-point numerical precision.
- Optimized state-vector memory organization.
- Exploration of parallel gate-processing architectures.
- Improved hardware resource utilization.
- Further timing and execution-latency optimization.
- Enhanced GUI visualization and verification capabilities.

## 17. Conclusion

This project demonstrates the hardware realization of selected quantum circuit simulation operations using a configurable FPGA architecture.

By implementing quantum-state transformations through Verilog RTL, the design explores the mapping of quantum simulation workloads into dedicated digital hardware.

The integration of fixed-point arithmetic, Python reference verification, and UART-based hardware interaction provides a hardware-software framework for configuring quantum circuits, processing state vectors, and evaluating implementation characteristics.

The project brings together digital system design, RTL development, quantum-state representation, hardware verification, and FPGA implementation in an application-specific accelerator architecture.

---

**Project Scope:** Hardware implementation and evaluation of selected existing quantum circuit simulation operations using a configurable FPGA architecture.
