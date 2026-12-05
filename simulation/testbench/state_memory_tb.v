
`timescale 1ns / 1ps

module state_memory_tb;

    reg clk;
    reg write_enable;

    reg [3:0] write_address;
    reg signed [15:0] write_real_data;
    reg signed [15:0] write_imag_data;

    reg [3:0] read_address_a;
    reg [3:0] read_address_b;

    wire signed [15:0] read_real_data_a;
    wire signed [15:0] read_imag_data_a;

    wire signed [15:0] read_real_data_b;
    wire signed [15:0] read_imag_data_b;

    integer errors;

    // Design Under Test
    state_memory #(
        .MAX_QUBITS(4),
        .DATA_WIDTH(16)
    ) DUT (
        .clk(clk),

        .write_enable(write_enable),
        .write_address(write_address),
        .write_real_data(write_real_data),
        .write_imag_data(write_imag_data),

        .read_address_a(read_address_a),
        .read_real_data_a(read_real_data_a),
        .read_imag_data_a(read_imag_data_a),

        .read_address_b(read_address_b),
        .read_real_data_b(read_real_data_b),
        .read_imag_data_b(read_imag_data_b)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Main test
    initial begin

        errors = 0;

        write_enable = 0;
        write_address = 0;
        write_real_data = 0;
        write_imag_data = 0;

        read_address_a = 0;
        read_address_b = 0;

        $display("================================");
        $display(" STATE MEMORY TEST");
        $display("================================");

        // Write address 0
        @(negedge clk);
        write_enable = 1;
        write_address = 0;
        write_real_data = 0;
        write_imag_data = 0;

        // Write address 1
        @(negedge clk);
        write_address = 1;
        write_real_data = 0;
        write_imag_data = 0;

        // Write address 2
        @(negedge clk);
        write_address = 2;
        write_real_data = 16384;
        write_imag_data = 0;

        // Write address 3
        @(negedge clk);
        write_address = 3;
        write_real_data = 0;
        write_imag_data = 0;

        // Stop writing
        @(negedge clk);
        write_enable = 0;

        // Read address 0 and 2 simultaneously
        read_address_a = 0;
        read_address_b = 2;

        #1;

        $display("--------------------------------");
        $display("READ PORT A - Address 0");
        $display("Real      = %0d", read_real_data_a);
        $display("Imaginary = %0d", read_imag_data_a);

        $display("READ PORT B - Address 2");
        $display("Real      = %0d", read_real_data_b);
        $display("Imaginary = %0d", read_imag_data_b);

        if ((read_real_data_a == 0) &&
            (read_imag_data_a == 0) &&
            (read_real_data_b == 16384) &&
            (read_imag_data_b == 0)) begin

            $display("TEST 1: PASS");

        end
        else begin

            $display("TEST 1: FAIL");
            errors = errors + 1;

        end

        // Read address 1 and 3 simultaneously
        read_address_a = 1;
        read_address_b = 3;

        #1;

        if ((read_real_data_a == 0) &&
            (read_imag_data_a == 0) &&
            (read_real_data_b == 0) &&
            (read_imag_data_b == 0)) begin

            $display("TEST 2: PASS");

        end
        else begin

            $display("TEST 2: FAIL");
            errors = errors + 1;

        end

        $display("--------------------------------");
        $display("TOTAL ERRORS = %0d", errors);

        if (errors == 0)
            $display("FINAL RESULT: PASS");
        else
            $display("FINAL RESULT: FAIL");

        $display("================================");

        $finish;

    end

endmodule
