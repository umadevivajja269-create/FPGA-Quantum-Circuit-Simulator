# Test Case 1 – Hadamard (H) Gate on Q0

## 1. Overview

This test case verifies the functionality and performance of the FPGA-Based Quantum Circuit Simulator by applying a Hadamard (H) gate to qubit Q0 in a two-qubit quantum circuit.

The design is evaluated through the following stages:

- Python-Based Classical Reference Simulation
- Vivado RTL Simulation
- Basys 3 FPGA Hardware Implementation
- Python GUI with UART Communication (Method B)

The numerical accuracy and execution time of the Python reference and FPGA implementation are also compared.

---

## 2. Test Configuration

| Parameter | Value |
|---|---|
| Test Case | Test Case 1 |
| Number of Qubits | 2 |
| Initial State | `\|00⟩` |
| Number of Gates | 1 |
| Gate Operation | Hadamard (H) |
| Target Qubit | Q0 |
| Control Qubit | Not Applicable |
| FPGA Board | Basys 3 |
| Clock Frequency | 100 MHz |
| Fixed-Point Format | Q2.14 |
| Fixed-Point Scale | 16384 |

---

## 3. Quantum Circuit Operation

The Hadamard gate is applied to Q0, creating an equal superposition of the two possible states of that qubit.

**Initial State:**

`|ψ_initial⟩ = |00⟩`

**Expected Final State:**

`|ψ_final⟩ = (|00⟩ + |10⟩) / √2`

### Expected Probability Distribution

| Basis State | Expected Probability |
|---|---:|
| `\|00⟩` | 0.5 |
| `\|01⟩` | 0.0 |
| `\|10⟩` | 0.5 |
| `\|11⟩` | 0.0 |

---

## 4. Verification and Implementation Results

### 4.1 Python-Based Classical Reference Simulation

The Python classical reference simulator calculates the final quantum state using floating-point arithmetic.

**Observed Results:**

- Real amplitude for `|00⟩`: approximately 0.70710678
- Real amplitude for `|10⟩`: approximately 0.70710678
- Probability of `|00⟩`: approximately 0.5
- Probability of `|10⟩`: approximately 0.5
- Total probability: approximately 1.0

### 4.2 Vivado RTL Simulation

The Verilog RTL design was verified using Vivado simulation.

The simulation waveforms demonstrate the circuit execution process, including:

- Circuit start
- Circuit busy
- Circuit completion
- Output state addresses
- Real and imaginary amplitudes

The expected fixed-point amplitude value is approximately 11585 for the two non-zero output states.

### 4.3 FPGA Hardware Implementation

The quantum circuit simulator was implemented on the Digilent Basys 3 FPGA development board.

The hardware demonstration verifies the H-gate operation on Q0 for the two-qubit circuit.

**Observed Execution Cycles:** 20 cycles

### 4.4 Python GUI – Method B

The Python GUI communicates with the FPGA through UART.

The GUI allows users to configure the quantum circuit and displays the final state amplitudes, probabilities, and FPGA execution cycles.

**Observed FPGA Output:**

| Parameter | Observed Value |
|---|---:|
| Real Amplitude of `\|00⟩` | 0.707092 |
| Real Amplitude of `\|10⟩` | 0.707092 |
| Imaginary Amplitudes | 0 |
| Probability of `\|00⟩` | 0.499979 |
| Probability of `\|10⟩` | 0.499979 |
| Total Probability | 0.999959 |
| FPGA Execution Cycles | 20 |

---

## 5. Numerical Accuracy Analysis

The Python reference simulator uses floating-point arithmetic, whereas the FPGA implementation uses Q2.14 fixed-point representation.

The fixed-point scale factor is 16384, and the Hadamard coefficient is represented by 11585.

The FPGA amplitude is:

`11585 / 16384 = 0.707092`

The FPGA output is close to the ideal floating-point amplitude of 0.70710678.

The small numerical difference is due to fixed-point quantization.

The observed probability values are also close to the expected theoretical values.

---

## 6. Execution Time and Performance Comparison

The execution time of the Python classical reference simulator is compared with the FPGA computation interval for the same test case.

### 6.1 Python Classical Reference

| Measurement | Execution Time |
|---|---:|
| Single Execution | 516.1 µs |
| Average Execution (100 Runs) | 5.141 µs |

### 6.2 FPGA Computation Time

The FPGA operates at a clock frequency of 100 MHz.

Clock period:

`1 / 100 MHz = 10 ns`

Measured execution cycles:

`20 cycles`

FPGA computation interval:

`20 × 10 ns = 200 ns`

### 6.3 Performance Comparison

| Platform | Execution Time |
|---|---:|
| Python Average | 5.141 µs |
| FPGA Computation Interval | 200 ns |

**Measured Computation-Time Ratio:**

`5.141 µs / 0.200 µs = 25.7`

Based on these measurements, the FPGA computation interval is approximately 25.7 times shorter than the Python average execution time.

**Measurement Note:** The FPGA measurement represents the circuit computation interval and excludes UART communication and GUI transfer overhead. The Python average is based on the recorded 100-run benchmark. This comparison is not a measurement of total end-to-end application latency.

---

## 7. Overall Result

The Hadamard gate operation on Q0 was verified for a two-qubit initial state of `|00⟩`.

The Python reference and FPGA GUI outputs demonstrate the expected equal-superposition state. Vivado simulation verifies the RTL operation, while the Basys 3 hardware implementation records 20 execution cycles.

The numerical results show close agreement between the floating-point reference and fixed-point FPGA implementation.

---

## 8. Conclusion

Test Case 1 demonstrates the functional verification of the Hadamard gate in the FPGA-Based Quantum Circuit Simulator.

The comparison between the Python classical reference and FPGA implementation shows close numerical agreement with a small fixed-point quantization difference.

The measured FPGA computation interval is 200 ns, compared with the Python benchmark average of 5.141 µs.

This test case establishes the correctness of a single-gate quantum operation and provides a measured computation-time comparison between software-based simulation and FPGA-based hardware acceleration.
