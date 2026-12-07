# Test Case 3 – Hadamard (H) and S Gate on Q0

## 1. Overview

This test case verifies the functionality and performance of the FPGA-Based Quantum Circuit Simulator by applying a Hadamard (H) gate followed by a Phase (S) gate to qubit Q0 in a two-qubit quantum circuit.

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
| Test Case | Test Case 3 |
| Number of Qubits | 2 |
| Initial State | `\|00⟩` |
| Number of Gates | 2 |
| Gate 1 | Hadamard (H) |
| Gate 1 Target | Q0 |
| Gate 2 | Phase (S) |
| Gate 2 Target | Q0 |
| Control Qubit | Not Applicable |
| FPGA Board | Basys 3 |
| Clock Frequency | 100 MHz |
| Fixed-Point Format | Q2.14 |
| Fixed-Point Scale | 16384 |

---

## 3. Quantum Circuit Operation

The Hadamard gate is first applied to Q0, creating an equal superposition of two quantum states. The S gate is then applied to the same qubit, introducing a phase transformation.

**Initial State:**

`|ψ_initial⟩ = |00⟩`

**Expected Final State:**

```text
Final State = (|00> + i * |10>) / sqrt(2)
```

### Expected Probability Distribution

| Basis State | Expected Probability |
|---|---:|
| `\|00⟩` | 0.5 |
| `\|01⟩` | 0.0 |
| `\|10⟩` | 0.5 |
| `\|11⟩` | 0.0 |

The S gate changes the phase of the amplitude associated with the state in which Q0 is 1. Therefore, the amplitude of state `10` appears in the imaginary component.

---

## 4. Verification and Implementation Results

### 4.1 Python-Based Classical Reference Simulation

The Python classical reference simulator calculates the final quantum state using floating-point arithmetic.

**Observed Results:**

| Basis State | Real Amplitude | Imaginary Amplitude | Probability |
|---|---:|---:|---:|
| `00` | 0.70710678 | 0.00000000 | 0.500000 |
| `01` | 0.00000000 | 0.00000000 | 0.000000 |
| `10` | 0.00000000 | 0.70710678 | 0.500000 |
| `11` | 0.00000000 | 0.00000000 | 0.000000 |

**Python Benchmark Results:**

| Measurement | Execution Time |
|---|---:|
| Single Execution | 59.700 µs |
| Average Execution (100 Runs) | 11.412 µs |
| Minimum Execution Time | 9.200 µs |
| Maximum Execution Time | 21.100 µs |

- Warm-up Runs: 10
- Benchmark Runs: 100
- Total Probability: 1.000000
- Normalization Check: PASS
- Benchmark Status: PASS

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
| Circuit Completion | 525 ns |
| Execution Time | 370 ns |
| Clock Period | 10 ns |
| Execution Cycles | 37 |
| Input Error | 0 |
| Circuit Error | 0 |

**Execution Time Calculation:**

```text
Execution Time = 525 ns - 155 ns
               = 370 ns

Execution Cycles = 370 ns / 10 ns
                 = 37 cycles
```

The simulation confirms successful execution of the H and S gate sequence. The output shows a real amplitude for state `00` and an imaginary amplitude for state `10`.

### 4.3 FPGA Hardware Implementation

The quantum circuit simulator was implemented on the Digilent Basys 3 FPGA development board.

The hardware demonstration verifies the sequential H and S gate operations on Q0 for the two-qubit circuit.

**Observed Execution Results:**

| Parameter | Observed Value |
|---|---:|
| Gate Sequence | H on Q0 followed by S on Q0 |
| Execution Cycles | 37 cycles |
| Clock Frequency | 100 MHz |
| FPGA Computation Time | 370 ns |

The hardware execution-cycle count matches the Vivado simulation result.

### 4.4 Python GUI – Method B

The Python GUI communicates with the FPGA through UART.

The GUI allows users to configure the quantum circuit and displays the final state amplitudes, probabilities, and FPGA execution cycles.

**Observed FPGA Output:**

| Parameter | Observed Value |
|---|---:|
| Real Amplitude of `00` | 0.707092 |
| Imaginary Amplitude of `00` | 0.000000 |
| Real Amplitude of `10` | 0.000000 |
| Imaginary Amplitude of `10` | 0.707092 |
| Probability of `00` | 0.499979 |
| Probability of `10` | 0.499979 |
| Total Probability | 0.999959 |
| FPGA Execution Cycles | 37 |

The GUI displayed the message:

`FPGA calculation completed successfully.`

The results confirm the expected phase transformation and successful communication between the Python GUI and FPGA hardware.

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

The FPGA correctly represents the real and imaginary amplitude components expected from the H and S gate operations.

The FPGA total probability is approximately 0.999959, which is close to the ideal value of 1.0.

---

## 6. Execution Time and Performance Comparison

The execution time of the Python classical reference simulator is compared with the FPGA computation interval for the same test case.

### 6.1 Python Classical Reference

| Measurement | Execution Time |
|---|---:|
| Single Execution | 59.700 µs |
| Average Execution (100 Runs) | 11.412 µs |

### 6.2 FPGA Computation Time

The FPGA operates at a clock frequency of 100 MHz.

Clock period:

`1 / 100 MHz = 10 ns`

Measured execution cycles:

`37 cycles`

FPGA computation interval:

`37 × 10 ns = 370 ns`

### 6.3 Performance Comparison

| Platform | Execution Time |
|---|---:|
| Python Average | 11.412 µs |
| FPGA Computation Interval | 370 ns |

**Measured Computation-Time Ratio:**

```text
11.412 µs / 0.370 µs = 30.84
```

Based on these measurements, the FPGA computation interval is approximately 30.84 times shorter than the Python average execution time.

**Measurement Note:** The FPGA measurement represents the circuit computation interval and excludes UART communication and GUI transfer overhead. The Python average is based on the recorded 100-run benchmark. This comparison is not a measurement of total end-to-end application latency.

---

## 7. Overall Result

The H and S gate operations on Q0 were verified for a two-qubit initial state of `|00⟩`.

The Python reference and FPGA GUI outputs demonstrate the expected superposition and phase transformation. Vivado simulation verifies the RTL operation, while the Basys 3 hardware implementation records 37 execution cycles.

The numerical results show close agreement between the floating-point reference and fixed-point FPGA implementation.

---

## 8. Conclusion

Test Case 3 demonstrates the functional verification of sequential Hadamard and Phase gate operations in the FPGA-Based Quantum Circuit Simulator.

The comparison between the Python classical reference and FPGA implementation shows close numerical agreement with a small fixed-point quantization difference.

The measured FPGA computation interval is 370 ns, compared with the Python benchmark average of 11.412 µs.

This test case establishes the correctness of sequential quantum gate operations and provides a measured computation-time comparison between software-based simulation and FPGA-based hardware acceleration.
