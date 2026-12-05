
`timescale 1ns / 1ps

module gate_processing_unit_tb;

    reg clk;
    reg reset;
    reg start;

    reg [2:0] num_qubits;
    reg [2:0] gate_type;
    reg [1:0] target_qubit;
    reg [1:0] control_qubit;

    wire [3:0] read_address_a;
    wire [3:0] read_address_b;

    wire signed [15:0] read_real_data_a;
    wire signed [15:0] read_imag_data_a;
    wire signed [15:0] read_real_data_b;
    wire signed [15:0] read_imag_data_b;

    wire dut_write_enable;
    wire [3:0] dut_write_address;
    wire signed [15:0] dut_write_real_data;
    wire signed [15:0] dut_write_imag_data;

    wire busy;
    wire done;
    wire error;

    // Testbench memory initialization interface
    reg load_mode;
    reg tb_write_enable;
    reg [3:0] tb_write_address;
    reg signed [15:0] tb_write_real_data;
    reg signed [15:0] tb_write_imag_data;

    wire memory_write_enable;
    wire [3:0] memory_write_address;
    wire signed [15:0] memory_write_real_data;
    wire signed [15:0] memory_write_imag_data;

    integer errors;
    integer i;

    assign memory_write_enable =
        load_mode ? tb_write_enable : dut_write_enable;

    assign memory_write_address =
        load_mode ? tb_write_address : dut_write_address;

    assign memory_write_real_data =
        load_mode ? tb_write_real_data : dut_write_real_data;

    assign memory_write_imag_data =
        load_mode ? tb_write_imag_data : dut_write_imag_data;

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Gate Processing Unit
    gate_processing_unit #(
        .MAX_QUBITS(4),
        .DATA_WIDTH(16)
    ) DUT (
        .clk(clk),
        .reset(reset),
        .start(start),

        .num_qubits(num_qubits),
        .gate_type(gate_type),
        .target_qubit(target_qubit),
        .control_qubit(control_qubit),

        .read_address_a(read_address_a),
        .read_address_b(read_address_b),

        .read_real_data_a(read_real_data_a),
        .read_imag_data_a(read_imag_data_a),
        .read_real_data_b(read_real_data_b),
        .read_imag_data_b(read_imag_data_b),

        .write_enable(dut_write_enable),
        .write_address(dut_write_address),
        .write_real_data(dut_write_real_data),
        .write_imag_data(dut_write_imag_data),

        .busy(busy),
        .done(done),
        .error(error)
    );

    // State Memory
    state_memory #(
        .MAX_QUBITS(4),
        .DATA_WIDTH(16)
    ) u_mem (
        .clk(clk),

        .write_enable(memory_write_enable),
        .write_address(memory_write_address),
        .write_real_data(memory_write_real_data),
        .write_imag_data(memory_write_imag_data),

        .read_address_a(read_address_a),
        .read_real_data_a(read_real_data_a),
        .read_imag_data_a(read_imag_data_a),

        .read_address_b(read_address_b),
        .read_real_data_b(read_real_data_b),
        .read_imag_data_b(read_imag_data_b)
    );

    // Load a computational basis state into memory
    task load_basis;
        input integer basis;
        integer j;
        begin
            load_mode = 1;

            for (j = 0; j < 16; j = j + 1) begin
                @(negedge clk);

                tb_write_enable = 1;
                tb_write_address = j;

                if (j == basis)
                    tb_write_real_data = 16'sd16384;
                else
                    tb_write_real_data = 0;

                tb_write_imag_data = 0;
            end

            @(negedge clk);
            tb_write_enable = 0;
            load_mode = 0;
        end
    endtask

    // Start one selected gate operation
    task run_gate;
        input [2:0] selected_gate;
        input [1:0] selected_target;
        input [1:0] selected_control;

        begin
            @(negedge clk);

            gate_type = selected_gate;
            target_qubit = selected_target;
            control_qubit = selected_control;

            start = 1;

            @(negedge clk);
            start = 0;

            wait(done || error);
            #1;

            if (error) begin
                $display("GATE ERROR: gate_type=%b", selected_gate);
                errors = errors + 1;
            end
        end
    endtask

    // Check one memory amplitude
    task check_amplitude;
        input integer address;
        input integer expected_real;
        input integer expected_imag;

        begin
            if ((u_mem.real_memory[address] !== expected_real) ||
                (u_mem.imag_memory[address] !== expected_imag)) begin

                $display("FAIL: Address %0d", address);
                $display("Expected: Real=%0d Imag=%0d",
                         expected_real, expected_imag);
                $display("Actual  : Real=%0d Imag=%0d",
                         u_mem.real_memory[address],
                         u_mem.imag_memory[address]);

                errors = errors + 1;
            end
        end
    endtask

    initial begin

        errors = 0;

        reset = 1;
        start = 0;

        num_qubits = 2;
        gate_type = 0;
        target_qubit = 0;
        control_qubit = 0;

        load_mode = 0;
        tb_write_enable = 0;
        tb_write_address = 0;
        tb_write_real_data = 0;
        tb_write_imag_data = 0;

        $display("======================================");
        $display(" GATE PROCESSING UNIT TEST");
        $display("======================================");

        repeat(2) @(negedge clk);
        reset = 0;

        // TEST 1: Hadamard gate on q0
        $display("\nTEST 1: H GATE");

        load_basis(0);
        run_gate(3'b000, 2'd0, 2'd0);

        check_amplitude(0, 11585, 0);
        check_amplitude(1, 0, 0);
        check_amplitude(2, 11585, 0);
        check_amplitude(3, 0, 0);

        $display("H GATE TEST COMPLETED");

        // TEST 2: X gate on q0
        $display("\nTEST 2: X GATE");

        load_basis(0);
        run_gate(3'b001, 2'd0, 2'd0);

        check_amplitude(0, 0, 0);
        check_amplitude(2, 16384, 0);

        $display("X GATE TEST COMPLETED");

        // TEST 3: S gate on q0
        $display("\nTEST 3: S GATE");

        load_basis(2);
        run_gate(3'b010, 2'd0, 2'd0);

        check_amplitude(2, 0, 16384);

        $display("S GATE TEST COMPLETED");

        // TEST 4: SDG gate on q0
        $display("\nTEST 4: SDG GATE");

        load_basis(2);
        run_gate(3'b011, 2'd0, 2'd0);

        check_amplitude(2, 0, -16384);

        $display("SDG GATE TEST COMPLETED");

        // TEST 5: CNOT control q0, target q1
        $display("\nTEST 5: CNOT GATE");

        load_basis(2);
        run_gate(3'b100, 2'd1, 2'd0);

        check_amplitude(2, 0, 0);
        check_amplitude(3, 16384, 0);

        $display("CNOT GATE TEST COMPLETED");

        // Final result
        $display("\n--------------------------------------");
        $display("TOTAL ERRORS = %0d", errors);

        if (errors == 0)
            $display("FINAL RESULT: PASS");
        else
            $display("FINAL RESULT: FAIL");

        $display("======================================");

        $finish;
    end

endmodule
