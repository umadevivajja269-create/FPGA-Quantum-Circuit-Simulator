
`timescale 1ns / 1ps

module input_interface_tb;

    // Input signals
    reg start;
    reg [2:0] num_qubits;
    reg [3:0] initial_state;
    reg [3:0] gate_count;
    reg [2:0] gate_type;
    reg [1:0] target_qubit;
    reg [1:0] control_qubit;

    // Output signals
    wire valid;
    wire error;

    // DUT: Design Under Test
    input_interface #(
        .MAX_QUBITS(4),
        .MAX_GATES(15)
    ) DUT (
        .start(start),
        .num_qubits(num_qubits),
        .initial_state(initial_state),
        .gate_count(gate_count),
        .gate_type(gate_type),
        .target_qubit(target_qubit),
        .control_qubit(control_qubit),
        .valid(valid),
        .error(error)
    );

    initial begin

        $display("======================================");
        $display(" MULTI-QUBIT INPUT INTERFACE TEST");
        $display("======================================");

        // Initial values
        start = 0;
        num_qubits = 0;
        initial_state = 0;
        gate_count = 0;
        gate_type = 0;
        target_qubit = 0;
        control_qubit = 0;

        #10;

        // TEST 1: One qubit - H gate
        num_qubits = 1;
        initial_state = 4'b0000;
        gate_count = 1;
        gate_type = 3'b000;
        target_qubit = 0;
        control_qubit = 0;
        start = 1;

        #10;
        $display("TEST 1: 1 Qubit");
        $display("Valid=%b Error=%b", valid, error);

        // TEST 2: Two qubits - H gate
        num_qubits = 2;
        initial_state = 4'b0000;
        gate_count = 2;
        gate_type = 3'b000;
        target_qubit = 1;

        #10;
        $display("TEST 2: 2 Qubits");
        $display("Valid=%b Error=%b", valid, error);

        // TEST 3: Three qubits - X gate
        num_qubits = 3;
        initial_state = 4'b0000;
        gate_count = 3;
        gate_type = 3'b001;
        target_qubit = 2;

        #10;
        $display("TEST 3: 3 Qubits");
        $display("Valid=%b Error=%b", valid, error);

        // TEST 4: Four qubits - CNOT gate
        num_qubits = 4;
        initial_state = 4'b0000;
        gate_count = 2;
        gate_type = 3'b100;
        target_qubit = 3;
        control_qubit = 1;

        #10;
        $display("TEST 4: 4 Qubits - CNOT");
        $display("Valid=%b Error=%b", valid, error);

        // TEST 5: Invalid target qubit
        num_qubits = 3;
        gate_type = 3'b000;
        target_qubit = 3;

        #10;
        $display("TEST 5: Invalid Target");
        $display("Valid=%b Error=%b", valid, error);

        // TEST 6: Invalid CNOT control
        num_qubits = 2;
        gate_type = 3'b100;
        target_qubit = 1;
        control_qubit = 2;

        #10;
        $display("TEST 6: Invalid CNOT Control");
        $display("Valid=%b Error=%b", valid, error);

        // TEST 7: Invalid gate encoding
        num_qubits = 2;
        gate_type = 3'b101;
        target_qubit = 0;

        #10;
        $display("TEST 7: Invalid Gate");
        $display("Valid=%b Error=%b", valid, error);

        start = 0;

        #10;

        $display("======================================");
        $display(" INPUT INTERFACE TEST COMPLETED");
        $display("======================================");

        $finish;

    end

endmodule
