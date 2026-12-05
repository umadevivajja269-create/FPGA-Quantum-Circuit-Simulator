
# Simulation Testbench Files

## 1. Introduction

This folder contains Verilog testbench files used to verify the FPGA-based quantum circuit simulator.

The testbenches are developed to check the functionality and correctness of individual hardware modules using Xilinx Vivado simulation.

## 2. Basic Quantum Computing Concepts

### What is Quantum Computing?

Quantum computing is a computing technology that uses quantum bits, called qubits, to represent and process information.

### What is a Qubit?

A qubit is the basic unit of quantum information. Unlike a classical bit, which can be either 0 or 1, a qubit can exist in a superposition of both basis states.

A single qubit is represented as:

|ψ⟩ = α|0⟩ + β|1⟩

Here:
- α represents the probability amplitude of state |0⟩.
- β represents the probability amplitude of state |1⟩.
- The sum of the probabilities is equal to 1 for a normalized state.

### What is Superposition?

Superposition means a qubit can be represented as a combination of the basis states |0⟩ and |1⟩.

### What are Quantum Gates?

Quantum gates are mathematical operations used to change quantum states. Our FPGA simulator supports five quantum gates:

- Hadamard (H) Gate
- Pauli-X (X) Gate
- Phase (S) Gate
- S-Dagger (SDG) Gate
- Controlled-NOT (CNOT) Gate

## 3. Quantum Circuit Simulation Concept

Our project simulates quantum circuit operations using FPGA hardware.

The user selects:
- Number of qubits
- Initial quantum state
- Number of gates
- Gate type and target qubit
- Control qubit for CNOT operations

The FPGA processes the selected gate instructions and calculates the final quantum state.

For an n-qubit system, the state vector contains 2ⁿ complex probability amplitudes.

Each complex amplitude contains:
- Real part
- Imaginary part

The probability of a basis state is calculated using:

Probability = Real² + Imaginary²

## 4. Purpose of Testbench Files

Testbench files are used to apply input signals to the hardware design and verify whether the modules produce the expected outputs.

They help identify functional errors before FPGA hardware implementation.

## 5. Testbench Modules

The following Verilog testbench files are included:

1. **quantum_calculator_top_tb.v** – Tests the top-level quantum calculator module.
2. **circuit_controller_tb.v** – Verifies the circuit execution control logic.
3. **gate_processing_unit_tb.v** – Tests the quantum gate processing operations.
4. **initial_state_generator_tb.v** – Verifies the generation of the selected initial quantum state.
5. **input_interface_tb.v** – Tests the user input configuration interface.
6. **instruction_memory_tb.v** – Verifies storage and retrieval of gate instructions.
7. **state_memory_tb.v** – Tests storage and retrieval of quantum state amplitudes.

## 6. Verification Using Xilinx Vivado

The testbench files are used in Xilinx Vivado to perform functional simulation.

The simulation process helps verify:
- Initial state generation
- Quantum gate operations
- Instruction storage
- State memory operations
- Circuit controller functionality
- Final quantum state calculations

## 7. Conclusion

These testbench files are an important part of the FPGA-based quantum circuit simulator development.

They help verify individual hardware modules and support functional validation of the overall quantum circuit simulation design before FPGA implementation.
