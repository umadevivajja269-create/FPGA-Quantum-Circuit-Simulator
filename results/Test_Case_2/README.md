# TEST CASE 2 – PAULI-X (X) GATE ON Q0

## 1. Overview

This test case verifies the functionality and performance of the FPGA-Based Quantum Circuit Simulator by applying a Pauli-X (X) gate to qubit Q0 in a two-qubit quantum circuit.

The Pauli-X gate performs a bit-flip operation, changing the state of the target qubit from |0> to |1>, or vice versa.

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
| Test Case | Test Case 2 |
| Number of Qubits | 2 |
| Initial State | \|00> |
| Number of Gates | 1 |
| Gate Operation | Pauli-X (X) |
| Target Qubit | Q0 |
| Control Qubit | Not Applicable |
| FPGA Board | Basys 3 |
| Clock Frequency | 100 MHz |
| Fixed-Point Format | Q2.14 |
| Fixed-Point Scale | 16384 |

---

## 3. Quantum Circuit Operation

The Pauli-X gate is applied to Q0, performing a bit-flip operation on the target qubit.

Pauli-X gate matrix:

    X = [0  1]
        [1  0]

Initial State:

    |psi_initial> = |00>

Expected Final State:

    |psi_final> = |10>

The X gate changes Q0 from 0 to 1 while Q1 remains unchanged.

### Expected Probability Distribution

| Basis State | Expected Probability |
|---|---:|
| \|00> | 0.0 |
| \|01> | 0.0 |
| \|10> | 1.0 |
| \|11> | 0.0 |

The expected output is a deterministic quantum state in which the probability of measuring |10> is 1.0.

---

## 4. Verification and Implementation Results

### 4.1 Python-Based Classical Reference Simulation

The Python classical reference simulator calculates the final quantum state using floating-point arithmetic.

The X gate operation on Q0 transforms the initial state |00> into |10>.

**Observed Results:**

- Real amplitude for |00>: 0.00000000
- Real amplitude for |01>: 0.00000000
- Real amplitude for |10>: 1.00000000
- Real amplitude for |11>: 0.00000000
- Imaginary amplitudes: 0
- Probability of |10>: 1.00000000
- Total probability: 1.00000000

The Python simulation confirms that the Pauli-X gate correctly performs the bit-flip operation on Q0.

### 4.2 Vivado RTL Simulation

The Verilog RTL design was verified using Vivado simulation.

The simulation waveforms demonstrate the circuit execution process, including:

- Circuit start signal activation
- Circuit busy signal during computation
- Circuit completion signal
- Output state addresses
- Real and imaginary amplitudes
- Successful completion of the X-gate operation

**Observed Waveform Results:**

| Parameter | Observed Value |
|---|---:|
| Number of Qubits | 2 |
| Initial State | \|00> |
| Gate Count | 1 |
| Circuit Start | 135 ns |
| Circuit End | 335 ns |
| Execution Time | 200 ns |
| Execution Cycles | 20 |
| Input Error | 0 |
| Circuit Error | 0 |

The waveform shows that the real amplitude of the output state |10> reaches 16384 in Q2.14 format, while the remaining basis states have zero amplitudes.

This confirms the correct RTL implementation of the Pauli-X gate.

### 4.3 FPGA Hardware Implementation

The quantum circuit simulator was implemented on the Digilent Basys 3 FPGA development board.

The hardware demonstration verifies the X-gate operation on Q0 for the two-qubit circuit.

**Observed Hardware Results:**

- Gate Operation: X Gate on Q0
- Number of Qubits: 2
- Initial State: |00>
- Execution Cycles: 20 cycles

### 4.4 Python GUI – Method B

The Python GUI communicates with the FPGA through UART.

The GUI allows users to configure the quantum circuit by selecting the number of qubits, initial state, gate count, gate type, and target qubit.

For this test case, the X gate is selected with Q0 as the target qubit.

After sending the circuit to the FPGA, the GUI displays the final state amplitudes, probabilities, and FPGA execution cycles.

**Observed FPGA Output:**

| Parameter | Observed Value |
|---|---:|
| Real Amplitude of \|00> | 0.000000 |
| Real Amplitude of \|01> | 0.000000 |
| Real Amplitude of \|10> | 1.000000 |
| Real Amplitude of \|11> | 0.000000 |
| Imaginary Amplitudes | 0 |
| Probability of \|10> | 1.000000 |
| Total Probability | 1.000000 |
| FPGA Execution Cycles | 20 |

The GUI output confirms successful execution of the Pauli-X gate through UART communication with the Basys 3 FPGA.

---

## 5. Numerical Accuracy Analysis

The Python reference simulator uses floating-point arithmetic, whereas the FPGA implementation uses Q2.14 fixed-point representation.

The fixed-point scale factor is 16384.

For the Pauli-X gate operation, the expected final amplitude of the output state |10> is 1.0.

The corresponding fixed-point representation is:

    Fixed-point amplitude = 1.0 x 16384
                          = 16384

Therefore, the FPGA amplitude is:

    FPGA amplitude = 16384 / 16384
                   = 1.0

### Numerical Comparison

| Parameter | Python Reference | FPGA Output |
|---|---:|---:|
| Amplitude of \|00> | 0.000000 | 0.000000 |
| Amplitude of \|01> | 0.000000 | 0.000000 |
| Amplitude of \|10> | 1.000000 | 1.000000 |
| Amplitude of \|11> | 0.000000 | 0.000000 |
| Total Probability | 1.000000 | 1.000000 |

The Python and FPGA outputs show identical numerical results for this test case.

Unlike the Hadamard gate, the Pauli-X gate does not require fractional amplitude representation for this initial state. Therefore, no fixed-point quantization error is observed in the resulting amplitudes.

The total probability remains equal to 1.0, confirming normalization of the final quantum state.

---

## 6. Execution Time and Performance Comparison

The execution time of the Python classical reference simulator is compared with the FPGA computation interval for the same test case.

### 6.1 Python Classical Reference

The Python simulator performance benchmark was executed for 100 runs with 10 warm-up runs.

**Observed Benchmark Results:**

| Measurement | Execution Time |
|---|---:|
| Single Execution | 149.1221 ms |
| Benchmark Runs | 100 |
| Warm-up Runs | 10 |
| Average Execution Time | 3.033 microseconds |
| Minimum Execution Time | 2.800 microseconds |
| Maximum Execution Time | 4.300 microseconds |

The average execution time is used for comparison with the FPGA computation interval.

### 6.2 FPGA Computation Time

The FPGA operates at a clock frequency of 100 MHz.

Clock period:

    T = 1 / 100 MHz
      = 10 ns

Measured execution cycles:

    20 cycles

FPGA computation interval:

    FPGA Time = 20 x 10 ns
              = 200 ns

Therefore, the measured FPGA computation interval is 200 ns.

### 6.3 Performance Comparison

| Platform | Execution Time |
|---|---:|
| Python Average | 3.033 microseconds |
| FPGA Computation Interval | 200 ns |

**Measured Computation-Time Ratio:**

    Performance Ratio = 3.033 / 0.200
                      = 15.165

Based on these measurements, the FPGA computation interval is approximately 15.17 times shorter than the average Python execution time.

This demonstrates the reduced computation time achieved by the FPGA implementation for the Pauli-X gate operation.

**Measurement Note:** The FPGA measurement represents the circuit computation interval and excludes UART communication and GUI transfer overhead. The Python average is based on the recorded 100-run benchmark. The single-execution measurement includes initial execution overhead and is not used in the performance ratio.

---

## 7. Overall Result

The Pauli-X gate operation on Q0 was successfully verified for a two-qubit initial state of |00>.

The Python reference simulator produces the expected final state |10>, with a real amplitude of 1.0 and a probability of 1.0.

Vivado RTL simulation confirms the correct operation of the circuit through the observed control signals and output amplitudes.

The Basys 3 FPGA hardware implementation successfully executes the X gate in 20 clock cycles.

The Python GUI with UART communication also displays the correct final quantum state and confirms successful FPGA computation.

The numerical results demonstrate exact agreement between the Python floating-point reference and FPGA Q2.14 implementation for this test case.

---

## 8. Conclusion

Test Case 2 demonstrates the successful functional verification of the Pauli-X (X) gate in the FPGA-Based Quantum Circuit Simulator.

The X gate correctly performs a bit-flip operation on qubit Q0, transforming the initial state |00> into the final state |10>.

The Python classical reference and FPGA implementation produce identical amplitudes and probability distributions, with a total probability of 1.0.

The measured FPGA computation interval is 200 ns, corresponding to 20 clock cycles at a 100 MHz clock frequency.

Compared with the Python benchmark average of 3.033 microseconds, the FPGA computation interval is approximately 15.17 times shorter.

This test case establishes the correctness of the Pauli-X gate operation and demonstrates the computational performance of the FPGA-based quantum circuit simulator.
