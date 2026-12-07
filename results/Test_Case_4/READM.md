# Test Case 4 – Hadamard (H) Gate on Q0 and X Gate on Q1

## 1. Overview

This test case verifies the functionality and performance of the FPGA-Based Quantum Circuit Simulator by applying a Hadamard (H) gate to qubit Q0, followed by a Pauli-X (X) gate on qubit Q1 in a two-qubit quantum circuit.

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
| Number of Qubits | 2 |
| Initial State | `\|00⟩` |
| Number of Gates | 2 |
| Gate 1 | Hadamard (H) |
| Gate 1 Target | Q0 |
| Gate 2 | Pauli-X (X) |
| Gate 2 Target | Q1 |
| Control Qubit | Not Applicable |
| FPGA Board | Basys 3 |
| Clock Frequency | 100 MHz |
| Fixed-Point Format | Q2.14 |
| Fixed-Point Scale | 16384 |

---

## 3. Quantum Circuit Operation

The Hadamard gate is first applied to Q0, creating an equal superposition. Then, the Pauli-X gate is applied to Q1, flipping the second qubit from 0 to 1.

**Initial State:**

`|ψ_initial⟩ = |00⟩`

**Expected Final State:**

```text
Final State = (|01> + |11>) / sqrt(2)
```

### Expected Probability Distribution

| Basis State | Expected Probability |
|---|---:|
| `\|00⟩` | 0.0 |
| `\|01⟩` | 0.5 |
| `\|10⟩` | 0.0 |
| `\|11⟩` | 0.5 |

The final state contains equal amplitudes in states `01` and `11`, with both amplitudes having zero imaginary components.

---

## 4. Verification and Implementation Results

### 4.1 Python-Based Classical Reference Simulation

The Python classical reference simulator calculates the final quantum state using floating-point arithmetic.

**Observed Results:**

| Basis State | Real Amplitude | Imaginary Amplitude |
|---|---:|---:|
| `00` | 0.00000000 | 0.00000000 |
| `01` | 0.70710678 | 0.00000000 |
| `10` | 0.00000000 | 0.00000000 |
| `11` | 0.70710678 | 0.00000000 |

**Python Benchmark Results:**

| Measurement | Execution Time |
|---|---:|
| Single Execution | 78.800 µs |
| Average Execution (100 Runs) | 7.373 µs |
| Minimum Execution Time | 6.600 µs |
| Maximum Execution Time | 63.300 µs |

- Warm-up Runs: 10
- Benchmark Runs: 100
- Total Probability: 1.000000
- Normalization Check: PASS
- Benchmark Status: PASS

The Python output confirms the expected non-zero amplitudes for states `01` and `11`.

**Note:** In the supplied Python screenshot, the individual probability column displays 0.000000 for all four states, although the total probability is 1.000000. The theoretical probabilities calculated from the displayed amplitudes are 0.5 for states `01` and `11`, and 0 for the other states. The individual probability display should be checked in the Python output before treating it as a verified result.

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
| Circuit Start | 155 ns |
| Circuit Completion | 545 ns |
| Execution Time | 390 ns |
| Clock Period | 10 ns |
| Execution Cycles | 39 |
| Input Error | 0 |
| Circuit Error | 0 |

**Execution Time Calculation:**

```text
Execution Time = 545 ns - 155 ns
               = 390 ns

Execution Cycles = 390 ns / 10 ns
                 = 39 cycles
```

The simulation confirms successful execution of the H and X gate sequence. The output amplitudes are generated for states `01` and `11`, with a fixed-point value of 11585 for each non-zero amplitude.

### 4.3 FPGA Hardware Implementation

The quantum circuit simulator was implemented on the Digilent Basys 3 FPGA development board.

The hardware demonstration verifies the sequential H and X gate operations on Q0 and Q1, respectively.

**Observed Execution Results:**

| Parameter | Observed Value |
|---|---:|
| FPGA Board | Basys 3 |
| Gate Sequence | H on Q0 followed by X on Q1 |
| Execution Cycles | 39 cycles |
| Clock Frequency | 100 MHz |
| FPGA Computation Time | 390 ns |

The hardware demonstration displays the execution-cycle count as 39 cycles.

### 4.4 Python GUI – Method B

The Python GUI communicates with the FPGA through UART.

The GUI allows users to configure the quantum circuit and displays the final state amplitudes, probabilities, and FPGA execution cycles.

**Observed FPGA Output:**

| Basis State | Real Amplitude | Imaginary Amplitude | Probability |
|---|---:|---:|---:|
| `00` | 0.000000 | 0.000000 | 0.000000 |
| `01` | 0.707092 | 0.000000 | 0.499979 |
| `10` | 0.000000 | 0.000000 | 0.000000 |
| `11` | 0.707092 | 0.000000 | 0.499979 |

**Observed GUI Results:**

| Parameter | Observed Value |
|---|---:|
| Total Probability | 0.999959 |
| FPGA Execution Cycles | 39 |
| Calculation Status | Successful |

The GUI displayed the message:

`FPGA calculation completed successfully.`

The results confirm successful UART communication and execution of the configured quantum circuit on the FPGA.

---

## 5. Numerical Accuracy Analysis

The Python reference simulator uses floating-point arithmetic, whereas the FPGA implementation uses Q2.14 fixed-point representation.

The fixed-point scale factor is 16384, and the Hadamard coefficient is represented by 11585.

**FPGA Amplitude Calculation:**

```text
11585 / 16384 = 0.707092
```

The Python reference amplitude is approximately 0.70710678, while the FPGA amplitude is approximately 0.707092.

The small numerical difference is due to fixed-point quantization.

The FPGA output correctly represents the expected real amplitudes for states `01` and `11`, with zero imaginary amplitudes.

The FPGA total probability is approximately 0.999959, which is close to the ideal value of 1.0.

---

## 6. Execution Time and Performance Comparison

The execution time of the Python classical reference simulator is compared with the FPGA computation interval for the same test case.

### 6.1 Python Classical Reference

| Measurement | Execution Time |
|---|---:|
| Single Execution | 78.800 µs |
| Average Execution (100 Runs) | 7.373 µs |

### 6.2 FPGA Computation Time

The FPGA operates at a clock frequency of 100 MHz.

Clock period:

`1 / 100 MHz = 10 ns`

Measured execution cycles:

`39 cycles`

FPGA computation interval:

`39 × 10 ns = 390 ns`

### 6.3 Performance Comparison

| Platform | Execution Time |
|---|---:|
| Python Average | 7.373 µs |
| FPGA Computation Interval | 390 ns |

**Measured Computation-Time Ratio:**

```text
7.373 µs / 0.390 µs = 18.91
```

Based on these measurements, the FPGA computation interval is approximately 18.91 times shorter than the Python average execution time.

**Measurement Note:** The FPGA measurement represents the circuit computation interval and excludes UART communication and GUI transfer overhead. The Python average is based on the recorded 100-run benchmark. This comparison is not a measurement of total end-to-end application latency.

---

## 7. Overall Result

The H gate operation on Q0 followed by the X gate operation on Q1 was verified for a two-qubit initial state of `|00⟩`.

The Python reference and FPGA GUI outputs demonstrate the expected final amplitudes for states `01` and `11`. Vivado simulation verifies the RTL operation, while the Basys 3 hardware implementation records 39 execution cycles.

The numerical results show close agreement between the floating-point reference and fixed-point FPGA implementation.

---

## 8. Conclusion

Test Case 5 demonstrates the successful execution of two sequential quantum gate operations on different qubits in the FPGA-Based Quantum Circuit Simulator.

The comparison between the Python classical reference and FPGA implementation shows close numerical agreement with a small fixed-point quantization difference.

The measured FPGA computation interval is 390 ns, compared with the Python benchmark average of 7.373 µs.

This test case establishes the correctness of sequential multi-qubit gate operations and provides a measured computation-time comparison between software-based simulation and FPGA-based hardware acceleration.
