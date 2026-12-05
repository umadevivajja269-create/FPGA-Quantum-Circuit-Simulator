
`timescale 1ns / 1ps

module circuit_controller_tb;

    // Clock and reset
    reg clk;
    reg reset;
    reg start;

    // User inputs
    reg [4:0] gate_count;
    reg [2:0] num_qubits;

    // Instruction Memory interface
    wire [3:0] instruction_address;
    wire [2:0] instruction_gate_type;
    wire [1:0] instruction_target_qubit;
    wire [1:0] instruction_control_qubit;

    reg write_enable;
    reg [3:0] write_address;
    reg [2:0] write_gate_type;
    reg [1:0] write_target_qubit;
    reg [1:0] write_control_qubit;

    // Gate Processing Unit interface
    wire gate_start;
    wire [2:0] gate_type;
    wire [2:0] gate_num_qubits;
    wire [1:0] target_qubit;
    wire [1:0] control_qubit;

    reg gate_busy;
    wire gate_done;
    reg gate_error;

    // Mock completion signal
    reg mock_gate_done;
    assign gate_done = mock_gate_done;

    // Controller outputs
    wire busy;
    wire circuit_done;
    wire circuit_error;

    integer errors;
    integer executed_count;
    integer timeout_count;

    // Instruction Memory
    instruction_memory IMEM (
        .clk(clk),
        .write_enable(write_enable),
        .write_address(write_address),
        .write_gate_type(write_gate_type),
        .write_target_qubit(write_target_qubit),
        .write_control_qubit(write_control_qubit),
        .read_address(instruction_address),
        .read_gate_type(instruction_gate_type),
        .read_target_qubit(instruction_target_qubit),
        .read_control_qubit(instruction_control_qubit)
    );

    // Circuit Controller
    circuit_controller DUT (
        .clk(clk),
        .reset(reset),
        .start(start),
        .gate_count(gate_count),
        .num_qubits(num_qubits),

        .instruction_address(instruction_address),
        .instruction_gate_type(instruction_gate_type),
        .instruction_target_qubit(instruction_target_qubit),
        .instruction_control_qubit(instruction_control_qubit),

        .gate_start(gate_start),
        .gate_type(gate_type),
        .gate_num_qubits(gate_num_qubits),
        .target_qubit(target_qubit),
        .control_qubit(control_qubit),

        .gate_busy(gate_busy),
        .gate_done(gate_done),
        .gate_error(gate_error),

        .busy(busy),
        .circuit_done(circuit_done),
        .circuit_error(circuit_error)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Mock Gate Processing Unit response
    // Each requested gate completes after one clock cycle.
    always @(posedge clk) begin
        if (reset)
            mock_gate_done <= 0;
        else if (gate_start)
            mock_gate_done <= 1;
        else
            mock_gate_done <= 0;
    end

    // Monitor instructions sent by controller
    always @(posedge clk) begin
        if (!reset && gate_start) begin

            executed_count = executed_count + 1;

            $display(
                "Gate %0d: Type=%b Target=%b Control=%b",
                executed_count,
                gate_type,
                target_qubit,
                control_qubit
            );

            case (executed_count)

                1: begin
                    if (gate_type !== 3'b000 ||
                        target_qubit !== 2'b00)
                        errors = errors + 1;
                end

                2: begin
                    if (gate_type !== 3'b001 ||
                        target_qubit !== 2'b01)
                        errors = errors + 1;
                end

                3: begin
                    if (gate_type !== 3'b100 ||
                        target_qubit !== 2'b01 ||
                        control_qubit !== 2'b00)
                        errors = errors + 1;
                end

                default: begin
                    $display("ERROR: Unexpected extra gate");
                    errors = errors + 1;
                end

            endcase
        end
    end

    // Main test
    initial begin

        clk = 0;
        reset = 1;
        start = 0;

        gate_count = 0;
        num_qubits = 0;

        gate_busy = 0;
        gate_error = 0;
        mock_gate_done = 0;

        write_enable = 0;
        write_address = 0;
        write_gate_type = 0;
        write_target_qubit = 0;
        write_control_qubit = 0;

        errors = 0;
        executed_count = 0;
        timeout_count = 0;

        $display("================================");
        $display(" CIRCUIT CONTROLLER TEST");
        $display("================================");

        // Release reset
        repeat (2) @(negedge clk);
        reset = 0;

        // Store user-selected instructions

        // Instruction 0: H on q0
        @(negedge clk);
        write_enable = 1;
        write_address = 0;
        write_gate_type = 3'b000;
        write_target_qubit = 2'b00;
        write_control_qubit = 2'b00;

        // Instruction 1: X on q1
        @(negedge clk);
        write_address = 1;
        write_gate_type = 3'b001;
        write_target_qubit = 2'b01;
        write_control_qubit = 2'b00;

        // Instruction 2: CNOT control q0, target q1
        @(negedge clk);
        write_address = 2;
        write_gate_type = 3'b100;
        write_target_qubit = 2'b01;
        write_control_qubit = 2'b00;

        @(negedge clk);
        write_enable = 0;

        // User circuit configuration
        num_qubits = 2;
        gate_count = 3;

        // Start circuit
        @(negedge clk);
        start = 1;

        @(negedge clk);
        start = 0;

        // Wait for circuit completion with timeout
        timeout_count = 0;

        while ((circuit_done !== 1'b1) &&
               (circuit_error !== 1'b1) &&
               (timeout_count < 100)) begin

            @(negedge clk);
            timeout_count = timeout_count + 1;

        end

        #1;

        if ((circuit_done !== 1'b1) &&
            (circuit_error !== 1'b1)) begin

            $display("ERROR: Controller timeout");
            errors = errors + 1;

        end

        if (circuit_error) begin

            $display("ERROR: Circuit controller reported error");
            errors = errors + 1;

        end

        if (executed_count != 3) begin

            $display(
                "ERROR: Expected 3 gates, executed %0d",
                executed_count
            );

            errors = errors + 1;

        end

        if (circuit_done)
            $display("Circuit completed successfully");

        $display("--------------------------------");
        $display("TOTAL ERRORS = %0d", errors);

        if (errors == 0 && circuit_done)
            $display("FINAL RESULT: PASS");
        else
            $display("FINAL RESULT: FAIL");

        $display("================================");

        $finish;

    end

endmodule
