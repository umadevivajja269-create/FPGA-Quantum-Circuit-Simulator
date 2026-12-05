
`timescale 1ns / 1ps

module instruction_memory_tb;

    reg clk;
    reg write_enable;
    reg [3:0] write_address;
    reg [2:0] write_gate_type;
    reg [1:0] write_target_qubit;
    reg [1:0] write_control_qubit;

    reg [3:0] read_address;
    wire [2:0] read_gate_type;
    wire [1:0] read_target_qubit;
    wire [1:0] read_control_qubit;

    integer errors;

    instruction_memory DUT (
        .clk(clk),
        .write_enable(write_enable),
        .write_address(write_address),
        .write_gate_type(write_gate_type),
        .write_target_qubit(write_target_qubit),
        .write_control_qubit(write_control_qubit),
        .read_address(read_address),
        .read_gate_type(read_gate_type),
        .read_target_qubit(read_target_qubit),
        .read_control_qubit(read_control_qubit)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Store one instruction
    task store_instruction;
        input [3:0] address;
        input [2:0] gate;
        input [1:0] target;
        input [1:0] control;
        begin
            @(negedge clk);
            write_enable = 1;
            write_address = address;
            write_gate_type = gate;
            write_target_qubit = target;
            write_control_qubit = control;

            @(posedge clk);
            #1;
            write_enable = 0;
        end
    endtask

    // Check one stored instruction
    task check_instruction;
        input [3:0] address;
        input [2:0] expected_gate;
        input [1:0] expected_target;
        input [1:0] expected_control;
        begin
            read_address = address;
            #1;

            if ((read_gate_type !== expected_gate) ||
                (read_target_qubit !== expected_target) ||
                (read_control_qubit !== expected_control))
            begin
                $display("FAIL: Address %0d", address);
                $display("Expected: Gate=%b Target=%b Control=%b",
                    expected_gate, expected_target, expected_control);
                $display("Actual:   Gate=%b Target=%b Control=%b",
                    read_gate_type, read_target_qubit,
                    read_control_qubit);
                errors = errors + 1;
            end
            else
            begin
                $display("PASS: Address %0d | Gate=%b Target=%b Control=%b",
                    address, read_gate_type,
                    read_target_qubit, read_control_qubit);
            end
        end
    endtask

    initial
    begin
        clk = 0;
        errors = 0;
        write_enable = 0;
        write_address = 0;
        write_gate_type = 0;
        write_target_qubit = 0;
        write_control_qubit = 0;
        read_address = 0;

        $display("==================================");
        $display(" INSTRUCTION MEMORY TEST");
        $display("==================================");

        // Store five gate instructions
        store_instruction(0, 3'b000, 2'b00, 2'b00); // H q0
        store_instruction(1, 3'b001, 2'b01, 2'b00); // X q1
        store_instruction(2, 3'b010, 2'b00, 2'b00); // S q0
        store_instruction(3, 3'b011, 2'b01, 2'b00); // SDG q1
        store_instruction(4, 3'b100, 2'b01, 2'b00); // CNOT c=q0, t=q1

        $display("");
        $display("Checking stored instructions...");

        check_instruction(0, 3'b000, 2'b00, 2'b00);
        check_instruction(1, 3'b001, 2'b01, 2'b00);
        check_instruction(2, 3'b010, 2'b00, 2'b00);
        check_instruction(3, 3'b011, 2'b01, 2'b00);
        check_instruction(4, 3'b100, 2'b01, 2'b00);

        $display("");
        $display("----------------------------------");
        $display("TOTAL ERRORS = %0d", errors);

        if (errors == 0)
            $display("FINAL RESULT: PASS");
        else
            $display("FINAL RESULT: FAIL");

        $display("==================================");
        $finish;
    end

endmodule
