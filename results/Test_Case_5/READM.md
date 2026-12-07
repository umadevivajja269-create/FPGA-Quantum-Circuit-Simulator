# Test Case 5 – Hadamard (H) Gate on Q0 in a Three-Qubit Circuit

## 1. Overview

This test case verifies the functionality and performance of the FPGA-Based Quantum Circuit Simulator by applying a Hadamard (H) gate to qubit Q0 in a three-qubit quantum circuit.

The circuit is initialized to the state `000`, and the Hadamard gate is applied to Q0 to generate an equal superposition.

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
| Test Case | Test Case 5 |
| Number of Qubits | 3 |
| Initial State | `000` |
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

The Hadamard gate is applied to Q0, creating an equal superposition between the two possible states of that qubit while the remaining qubits retain their initial values.

**Initial State:**

`|ψ_initial⟩ = |000⟩`

**Expected Final State:**

```text
Final State = (|000> + |100>) / sqrt(2)
```

### Expected Probability Distribution

| Basis State | Expected Probability |
|---|---:|
| `000` | 0.5 |
| `001` | 0.0 |
| `010` | 0.0 |
| `011` | 0.0 |
| `100` | 0.5 |
| `101` | 0.0 |
| `110` | 0.0 |
| `111` | 0.0 |

---

## 4. Verification and Implementation Results

### 4.1 Python-Based Classical Reference Simulation

The Python classical reference simulator calculates the final quantum state using floating-point arithmetic.

**Observed Results:**

| Basis State | Real Amplitude | Imaginary Amplitude | Probability |
|---|---:|---:|---:|
| `000` | 0.70710678 | 0.00000000 | 0.500000 |
| `001` | 0.00000000 | 0.00000000 | 0.000000 |
| `010` | 0.00000000 | 0.00000000 | 0.000000 |
| `011` | 0.00000000 | 0.00000000 | 0.000000 |
| `100` | 0.70710678 | 0.00000000 | 0.500000 |
| `101` | 0.00000000 | 0.00000000 | 0.000000 |
| `110` | 0.00000000 | 0.00000000 | 0.000000 |
| `111` | 0.00000000 | 0.00000000 | 0.000000 |

**Python Benchmark Results:**

| Measurement | Execution Time |
|---|---:|
| Single Execution | 565.600 µs |
| Average Execution (100 Runs) | 7.796 µs |
| Minimum Execution Time | 6.400 µs |
| Maximum Execution Time | 12.400 µs |

- Warm-up Runs: 10
- Benchmark Runs: 100
- Total Probability: 1.000000
- Normalization Check: PASS
- Benchmark Status: PASS

The Python output confirms the expected equal superposition in states `000` and `100`.

### 4.2 Vivado RTL Simulation

The Verilog RTL design was verified using Vivado simulation.

The simulation waveforms demonstrate the circuit execution process, including:

- Circuit start
- Circuit busy
- Circuit completion
- Output state addresses
- Real and imaginary amplitudes

**Observed Simulation Timing:**

| Parameter | Observed Value |
|---|---:|
| Circuit Start | 175 ns |
| Circuit Completion | 495 ns |
| Execution Time | 320 ns |
| Clock Period | 10 ns |
| Execution Cycles | 32 |
| Input Error | 0 |
| Circuit Error | 0 |

**Execution Time Calculation:**

```text
Execution Time = 495 ns - 175 ns
               = 320 ns

Execution Cycles = 320 ns / 10 ns
                 = 32 cycles
```

The simulation confirms successful execution of the Hadamard gate on Q0 in the three-qubit circuit.

The expected fixed-point amplitude value is approximately 11585 for the two non-zero output states.

### 4.3 FPGA Hardware Implementation

The quantum circuit simulator was implemented on the Digilent Basys 3 FPGA development board.

The hardware demonstration verifies the H-gate operation on Q0 for the three-qubit circuit.

**Observed Execution Results:**

| Parameter | Observed Value |
|---|---:|
| FPGA Board | Basys 3 |
| Number of Qubits | 3 |
| Gate Operation | H on Q0 |
| Execution Cycles | 32 cycles |
| Clock Frequency | 100 MHz |
| FPGA Computation Time | 320 ns |

The hardware demonstration displays an execution count of 32 cycles.

### 4.4 Python GUI – Method B

The Python GUI communicates with the FPGA through UART.

The GUI allows users to configure the three-qubit quantum circuit and displays the final state amplitudes, probabilities, and FPGA execution cycles.

**Observed FPGA Output:**

| Basis State | Real Amplitude | Imaginary Amplitude | Probability |
|---|---:|---:|---:|
| `000` | 0.707107 | 0.000000 | 0.500000 |
| `001` | 0.000000 | 0.000000 | 0.000000 |
| `010` | 0.000000 | 0.000000 | 0.000000 |
| `011` | 0.000000 | 0.000000 | 0.000000 |
| `100` | 0.707107 | 0.000000 | 0.500000 |
| `101` | 0.000000 | 0.000000 | 0.000000 |
| `110` | 0.000000 | 0.000000 | 0.000000 |
| `111` | 0.000000 | 0.000000 | 0.000000 |

**Observed GUI Results:**

| Parameter | Observed Value |
|---|---:|
| Total Probability | 1.000000 |
| FPGA Execution Cycles | 32 |
| Calculation Status | Successful |

The GUI displayed the FPGA output with a total probability of 1.000000 and an execution count of 32 cycles.

---

## 5. Numerical Accuracy Analysis

The Python reference simulator uses floating-point arithmetic, whereas the FPGA implementation uses Q2.14 fixed-point representation.

The fixed-point scale factor is 16384, and the Hadamard coefficient is represented by 11585.

**FPGA Amplitude Calculation:**

```text
11585 / 16384 = 0.707092
```

The ideal Python amplitude is approximately 0.70710678, while the corresponding fixed-point FPGA amplitude is approximately 0.707092.

The small numerical difference is due to fixed-point quantization.

The GUI displays the amplitude rounded to six decimal places as 0.707107. The total probability displayed by the GUI is 1.000000.

The results demonstrate the expected equal-superposition behaviour for the three-qubit circuit.

---

## 6. Execution Time and Performance Comparison

The execution time of the Python classical reference simulator is compared with the FPGA computation interval for the same test case.

### 6.1 Python Classical Reference

| Measurement | Execution Time |
|---|---:|
| Single Execution | 565.600 µs |
| Average Execution (100 Runs) | 7.796 µs |

### 6.2 FPGA Computation Time

The FPGA operates at a clock frequency of 100 MHz.

Clock period:

`1 / 100 MHz = 10 ns`

Measured execution cycles:

`32 cycles`

FPGA computation interval:

`32 × 10 ns = 320 ns`

### 6.3 Performance Comparison

| Platform | Execution Time |
|---|---:|
| Python Average | 7.796 µs |
| FPGA Computation Interval | 320 ns |

**Measured Computation-Time Ratio:**

```text
7.796 µs / 0.320 µs = 24.36
```

Based on these measurements, the FPGA computation interval is approximately 24.36 times shorter than the Python average execution time.

**Measurement Note:** The FPGA measurement represents the circuit computation interval and excludes UART communication and GUI transfer overhead. The Python average is based on the recorded 100-run benchmark. This comparison is not a measurement of total end-to-end application latency.

---

## 7. Overall Result

The Hadamard gate operation on Q0 was successfully verified for a three-qubit initial state of `000`.

The Python reference and FPGA GUI outputs demonstrate the expected equal-superposition state in basis states `000` and `100`.

Vivado simulation verifies the RTL operation, while the Basys 3 hardware implementation records 32 execution cycles.

The numerical results show close agreement between the floating-point reference and fixed-point FPGA implementation.

---

## 8. Conclusion

Test Case 5 demonstrates the successful execution of a Hadamard gate operation in a three-qubit quantum circuit using the FPGA-Based Quantum Circuit Simulator.

The comparison between the Python classical reference and FPGA implementation shows close numerical agreement with a small fixed-point quantization difference.

The measured FPGA computation interval is 320 ns, compared with the Python benchmark average of 7.796 µs.

This test case demonstrates the simulator's ability to execute and verify a quantum gate operation on a three-qubit circuit and provides a measured computation-time comparison between software-based simulation and FPGA-based hardware acceleration.
