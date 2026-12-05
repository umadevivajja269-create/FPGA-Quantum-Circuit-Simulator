
`timescale 1ns / 1ps

module initial_state_generator_tb;

    // Input signals
    reg clk;
    reg reset;
    reg start;

    reg [2:0] num_qubits;
    reg [3:0] initial_basis_state;

    // Output signals
    wire [3:0] write_address;
    wire signed [15:0] real_data;
    wire signed [15:0] imag_data;

    wire write_enable;
    wire busy;
    wire done;

    integer write_count;
    integer error_count;

    // Design Under Test
    initial_state_generator #(
        .MAX_QUBITS(4),
        .DATA_WIDTH(16)
    ) DUT (
        .clk(clk),
        .reset(reset),
        .start(start),
        .num_qubits(num_qubits),
        .initial_basis_state(initial_basis_state),
        .write_address(write_address),
        .real_data(real_data),
        .imag_data(imag_data),
        .write_enable(write_enable),
        .busy(busy),
        .done(done)
    );

    // Clock generation: 10 ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Monitor memory write operations
    always @(negedge clk) begin

        if (write_enable) begin

            $display("--------------------------------");
            $display("Memory Address : %0d", write_address);
            $display("Real Data      : %0d", real_data);
            $display("Imaginary Data : %0d", imag_data);

            // Expected amplitude for basis state 10
            if (write_address == 2) begin

                if ((real_data === 16'sd16384) &&
                    (imag_data === 16'sd0)) begin
                    $display("Address 2: PASS");
                end
                else begin
                    $display("Address 2: FAIL");
                    error_count = error_count + 1;
                end

            end
            else begin

                if ((real_data === 16'sd0) &&
                    (imag_data === 16'sd0)) begin
                    $display("Address %0d: PASS", write_address);
                end
                else begin
                    $display("Address %0d: FAIL", write_address);
                    error_count = error_count + 1;
                end

            end

            write_count = write_count + 1;

        end

        if (done) begin

            $display("================================");
            $display(" INITIAL STATE GENERATOR RESULT ");
            $display("================================");

            $display("Total Memory Writes : %0d", write_count);
            $display("Error Count         : %0d", error_count);

            if ((write_count == 4) && (error_count == 0))
                $display("FINAL RESULT: PASS");
            else
                $display("FINAL RESULT: FAIL");

            $display("================================");

            $finish;
        end

    end

    // Main test sequence
    initial begin

        write_count = 0;
        error_count = 0;

        // Initial values
        reset = 1;
        start = 0;
        num_qubits = 0;
        initial_basis_state = 0;

        #20;

        // Release reset
        reset = 0;

        #10;

        // TEST: 2 Qubits, Initial State = 10
        num_qubits = 2;
        initial_basis_state = 4'b0010;

        $display("================================");
        $display(" INITIAL STATE GENERATOR TEST");
        $display(" Qubits        : 2");
        $display(" Initial State : 10");
        $display("================================");

        start = 1;

        #10;
        start = 0;

    end

    // Safety timeout
    initial begin
        #500;
        $display("TIMEOUT: Simulation did not complete");
        $finish;
    end

endmodule
