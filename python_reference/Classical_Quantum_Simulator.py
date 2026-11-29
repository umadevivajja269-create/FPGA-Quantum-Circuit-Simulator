import math
import time

# ========================================

#====================
# QUANTUM GATE ACCELERATOR
# CLASSICAL PYTHON REFERENCE MODEL
# User-Configurable Quantum Circuit Simulator
# Performance Benchmark Version
# Q2.14 OUTPUT FORMAT
# ============================================================
BENCHMARK_RUNS = 100
WARMUP_RUNS = 10
MAX_QUBITS = 12
NORMALIZATION_TOLERANCE = 1e-9

FRACTIONAL_BITS = 14
Q_SCALE = 1 << FRACTIONAL_BITS  # 16384


# ============================================================
# Q2.14 CONVERSION
# ============================================================

def to_q214(value):

    # Round to nearest integer.
    # Python round uses ties-to-even rounding.
    return int(round(value * Q_SCALE))


# ============================================================
# 1. QUANTUM GATE OPERATIONS
# ============================================================

def apply_gate(state, gate, n, target, control=None):

    size = len(state)
    result = state.copy()

    target_bit = 1 << (n - 1 - target)

    if gate == "H":

        factor = 1 / math.sqrt(2)

        for i in range(size):

            if (i & target_bit) == 0:

                j = i | target_bit

                a = state[i]
                b = state[j]

                result[i] = (a + b) * factor
                result[j] = (a - b) * factor

    elif gate == "X":

        for i in range(size):

            if (i & target_bit) == 0:

                j = i | target_bit

                result[i] = state[j]
                result[j] = state[i]

    elif gate == "S":

        for i in range(size):

            if i & target_bit:
                result[i] = state[i] * 1j

    elif gate == "SDG":

        for i in range(size):

            if i & target_bit:
                result[i] = state[i] * (-1j)

    elif gate == "CNOT":

        control_bit = 1 << (n - 1 - control)

        for i in range(size):

            if (i & control_bit) and not (i & target_bit):

                j = i | target_bit

                result[i] = state[j]
                result[j] = state[i]

    return result


# ============================================================
# 2. INITIAL QUANTUM STATE
# ============================================================

def create_initial_state(n, initial):

    size = 2 ** n

    state = [0j] * size

    initial_index = int(initial, 2)

    state[initial_index] = 1 + 0j

    return state


# ============================================================
# 3. QUANTUM CIRCUIT EXECUTION
# ============================================================

def execute_circuit(initial_state, circuit, n):

    state = initial_state.copy()

    for gate, target, control in circuit:

        state = apply_gate(
            state,
            gate,
            n,
            target,
            control
        )

    return state


# ============================================================
# 4. PERFORMANCE BENCHMARKING
# ============================================================

def benchmark_circuit(initial_state, circuit, n):

    execution_times = []

    for _ in range(WARMUP_RUNS):

        execute_circuit(initial_state, circuit, n)

    for _ in range(BENCHMARK_RUNS):

        start_time = time.perf_counter_ns()

        execute_circuit(initial_state, circuit, n)

        end_time = time.perf_counter_ns()

        elapsed_time = (
            end_time - start_time
        ) / 1_000_000_000

        execution_times.append(elapsed_time)

    average_time = sum(execution_times) / BENCHMARK_RUNS
    minimum_time = min(execution_times)
    maximum_time = max(execution_times)

    return average_time, minimum_time, maximum_time


# ============================================================
# 5. MAIN PROGRAM
# ============================================================

def main():

    print("=" * 90)
    print("       QUANTUM GATE ACCELERATOR")
    print("       CLASSICAL PYTHON REFERENCE MODEL")
    print("       PERFORMANCE BENCHMARK VERSION")
    print("       Q2.14 FIXED-POINT OUTPUT")
    print("=" * 90)

    # ---------------- USER INPUT ----------------

    while True:

        try:

            n = int(input("\nEnter number of qubits (1-12): "))

            if 1 <= n <= MAX_QUBITS:
                break

            print("Please enter a value between 1 and 12.")

        except ValueError:

            print("Enter a valid integer.")

    size = 2 ** n

    print("\nNumber of basis states:", size)

    while True:

        initial = input(
            f"Enter initial state ({n} bits, e.g. 00): "
        ).strip()

        if (
            len(initial) == n
            and all(bit in "01" for bit in initial)
        ):
            break

        print("Invalid initial state.")

    initial_state = create_initial_state(n, initial)

    # ---------------- GATE CONFIGURATION ----------------

    gates = ["H", "X", "S", "SDG", "CNOT"]

    print("\nAvailable gates:", ", ".join(gates))

    while True:

        try:

            gate_count = int(input("\nEnter number of gates: "))

            if gate_count >= 0:
                break

            print("Gate count cannot be negative.")

        except ValueError:

            print("Enter a valid integer.")

    circuit = []

    for k in range(gate_count):

        print(f"\n---------- GATE {k + 1} ----------")

        while True:

            gate = input(
                "Select gate (H/X/S/SDG/CNOT): "
            ).strip().upper()

            if gate in gates:
                break

            print("Invalid gate selection.")

        while True:

            try:

                target = int(
                    input(f"Enter target qubit (0 to {n - 1}): ")
                )

                if 0 <= target < n:
                    break

                print("Invalid target qubit.")

            except ValueError:

                print("Enter a valid integer.")

        control = None

        if gate == "CNOT":

            while True:

                try:

                    control = int(
                        input(f"Enter control qubit (0 to {n - 1}): ")
                    )

                    if 0 <= control < n and control != target:
                        break

                    print(
                        "Control and target must be different."
                    )

                except ValueError:

                    print("Enter a valid integer.")

        circuit.append((gate, target, control))

    # ---------------- CIRCUIT INFORMATION ----------------

    print("\n" + "=" * 75)
    print("CONFIGURED QUANTUM CIRCUIT")
    print("=" * 75)

    for k, (gate, target, control) in enumerate(circuit, start=1):

        if gate == "CNOT":

            print(
                f"Gate {k}: CNOT | Control: q{control} "
                f"| Target: q{target}"
            )

        else:

            print(f"Gate {k}: {gate} | Target: q{target}")

    # ---------------- SINGLE EXECUTION ----------------

    start_time = time.perf_counter_ns()

    final_state = execute_circuit(
        initial_state,
        circuit,
        n
    )

    end_time = time.perf_counter_ns()

    single_execution_time = (
        end_time - start_time
    ) / 1_000_000_000

    # ---------------- BENCHMARK EXECUTION ----------------

    average_time, minimum_time, maximum_time = benchmark_circuit(
        initial_state,
        circuit,
        n
    )

    # ---------------- FINAL QUANTUM STATE ----------------

    print("\n" + "=" * 115)
    print("FINAL QUANTUM STATE - Q2.14 FORMAT")
    print("=" * 115)

    print(
        f"{'Index':<7}"
        f"{'Basis':<10}"
        f"{'Real (Float)':<17}"
        f"{'Imag (Float)':<17}"
        f"{'Real (Q2.14)':<16}"
        f"{'Imag (Q2.14)':<16}"
        f"{'Probability':<16}"
    )

    print("-" * 115)

    total_probability = 0.0

    for i, amplitude in enumerate(final_state):

        basis = format(i, f"0{n}b")

        real = amplitude.real
        imag = amplitude.imag

        real_q214 = to_q214(real)
        imag_q214 = to_q214(imag)

        probability = abs(amplitude) ** 2

        total_probability += probability

        print(
            f"{i:<7}"
            f"{'|' + basis + '>':<10}"
            f"{real:<17.8f}"
            f"{imag:<17.8f}"
            f"{real_q214:<16d}"
            f"{imag_q214:<16d}"
            f"{probability:<16.8f}"
        )

    print("-" * 115)

    print(f"Q2.14 Scale       : {Q_SCALE}")
    print(f"Total Probability : {total_probability:.12f}")
    print(f"State Count       : {size}")

    # ---------------- PERFORMANCE RESULTS ----------------

    print("\n" + "=" * 75)
    print("PERFORMANCE BENCHMARK RESULTS")
    print("=" * 75)

    print(
        f"Single Execution Time : "
        f"{single_execution_time:.9f} seconds"
    )

    print(f"Benchmark Runs        : {BENCHMARK_RUNS}")
    print(f"Warm-up Runs          : {WARMUP_RUNS}")

    print(
        f"Average Execution Time: "
        f"{average_time:.9f} seconds"
    )

    print(
        f"Minimum Execution Time: "
        f"{minimum_time:.9f} seconds"
    )

    print(
        f"Maximum Execution Time: "
        f"{maximum_time:.9f} seconds"
    )

    print("=" * 75)

    # ---------------- NORMALIZATION CHECK ----------------

    if abs(total_probability - 1.0) < NORMALIZATION_TOLERANCE:

        print("Normalization         : PASS")

    else:

        print("Normalization         : FAIL")

    print("Benchmark Completed  : PASS")

    print("=" * 75)
    print("SIMULATION COMPLETED")
    print("=" * 75)


if __name__ == "__main__":
    main()

