
`timescale 1ns / 1ps

module quantum_calculator_top_tb;

// =====================================================
// CONFIGURATION FILE
// =====================================================

parameter CONFIG_FILE =
"C:/Vivado_Projects/MAJOR_PROJECT _1/quantum_input.txt";

// =====================================================
// DUT SIGNALS
// =====================================================

reg clk;
reg reset;

reg [2:0] num_qubits;
reg [3:0] initial_state;
reg [4:0] gate_count;

reg initialize_start;
wire initialize_busy;
wire initialize_done;

reg instruction_write_enable;
reg [3:0] instruction_write_address;
reg [2:0] instruction_write_gate;
reg [1:0] instruction_write_target;
reg [1:0] instruction_write_control;

wire instruction_valid;
wire input_error;

reg circuit_start;
wire circuit_busy;
wire circuit_done;
wire circuit_error;

reg [3:0] result_read_address;
wire signed [15:0] result_real;
wire signed [15:0] result_imag;

// =====================================================
// USER GATE STORAGE - MAXIMUM 16 GATES
// =====================================================

integer gate_types [0:15];
integer gate_targets [0:15];
integer gate_controls [0:15];

// =====================================================
// INTERNAL VARIABLES
// =====================================================

integer file_handle;
integer scan_count;

integer temp_qubits;
integer temp_initial_state;
integer temp_gate_count;

integer errors;
integer timeout_count;
integer state_count;
integer i;

reg config_valid;
reg execution_pass;

// =====================================================
// DUT INSTANTIATION
// =====================================================

quantum_calculator_top DUT (
    .clk(clk),
    .reset(reset),

    .num_qubits(num_qubits),
    .initial_state(initial_state),
    .gate_count(gate_count),

    .initialize_start(initialize_start),
    .initialize_busy(initialize_busy),
    .initialize_done(initialize_done),

    .instruction_write_enable(instruction_write_enable),
    .instruction_write_address(instruction_write_address),
    .instruction_write_gate(instruction_write_gate),
    .instruction_write_target(instruction_write_target),
    .instruction_write_control(instruction_write_control),

    .instruction_valid(instruction_valid),
    .input_error(input_error),

    .circuit_start(circuit_start),
    .circuit_busy(circuit_busy),
    .circuit_done(circuit_done),
    .circuit_error(circuit_error),

    .result_read_address(result_read_address),
    .result_real(result_real),
    .result_imag(result_imag)
);

// =====================================================
// CLOCK GENERATION
// =====================================================

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// =====================================================
// TASK: READ NEXT NUMERIC LINE
// Skips blank lines and comment lines
// =====================================================

task read_data_line;

    input integer fd;
    output integer a;
    output integer b;
    output integer c;
    output integer conversions;

    reg [8*256-1:0] line_buffer;
    integer chars_read;

    begin
        a = 0;
        b = 0;
        c = 0;
        conversions = 0;

        while ((conversions == 0) && (!$feof(fd))) begin

            line_buffer = 0;
            chars_read = $fgets(line_buffer, fd);

            if (chars_read != 0) begin
                conversions = $sscanf(
                    line_buffer, "%d %d %d", a, b, c
                );
            end

        end
    end

endtask

// =====================================================
// TASK: LOAD ONE GATE INTO DUT
// =====================================================

task load_gate;

    input integer address;
    input integer gate;
    input integer target;
    input integer control;

    begin

        @(negedge clk);

        instruction_write_enable  = 1'b1;
        instruction_write_address = address;
        instruction_write_gate    = gate;
        instruction_write_target  = target;
        instruction_write_control = control;

        #1;

        if ((instruction_valid !== 1'b1) ||
            (input_error !== 1'b0)) begin

            $display(
                "ERROR: Gate %0d rejected by DUT",
                address + 1
            );

            errors = errors + 1;

        end
        else begin

            $display(
                "Gate %0d accepted: Type=%0d Target=q%0d Control=q%0d",
                address + 1,
                gate,
                target,
                control
            );

        end

        @(negedge clk);
        instruction_write_enable = 1'b0;

    end

endtask

// =====================================================
// MAIN SIMULATION
// =====================================================

initial begin

    errors = 0;
    timeout_count = 0;
    state_count = 0;
    config_valid = 1'b1;
    execution_pass = 1'b0;

    reset = 1'b1;

    num_qubits = 0;
    initial_state = 0;
    gate_count = 0;

    initialize_start = 0;

    instruction_write_enable = 0;
    instruction_write_address = 0;
    instruction_write_gate = 0;
    instruction_write_target = 0;
    instruction_write_control = 0;

    circuit_start = 0;
    result_read_address = 0;

    // =================================================
    // PROJECT HEADER
    // =================================================

    $display("");
    $display("================================================");
    $display("          QUANTUM GATE ACCELERATOR");
    $display("          TXT FILE INPUT MODE");
    $display("================================================");

    // =================================================
    // OPEN CONFIGURATION FILE
    // =================================================

    $display("");
    $display("Opening configuration file:");
    $display("%0s", CONFIG_FILE);

    file_handle = $fopen(CONFIG_FILE, "r");

    if (file_handle == 0) begin

        $display("Primary path failed.");
        $display("Trying XSim working folder...");

        file_handle = $fopen("quantum_input.txt", "r");

    end

    if (file_handle == 0) begin

        $display("");
        $display("ERROR: Cannot open quantum_input.txt");
        $display("Check the TXT file location and filename.");
        $display("Simulation stopped.");

        errors = errors + 1;
        config_valid = 1'b0;

    end
    else begin

        $display("SUCCESS: Configuration file opened.");
        $display("Reading configuration...");

        // =============================================
        // READ MAIN CONFIGURATION
        // Format: Qubits Initial_State Gate_Count
        // =============================================

        read_data_line(
            file_handle,
            temp_qubits,
            temp_initial_state,
            temp_gate_count,
            scan_count
        );

        if (scan_count != 3) begin

            $display("ERROR: Invalid main configuration line.");
            config_valid = 1'b0;

        end
        else begin

            num_qubits = temp_qubits;
            initial_state = temp_initial_state;
            gate_count = temp_gate_count;

        end

        // =============================================
        // VALIDATE MAIN CONFIGURATION
        // =============================================

        if (config_valid) begin

            if ((temp_qubits < 1) || (temp_qubits > 4)) begin
                $display("ERROR: Qubits must be between 1 and 4.");
                config_valid = 1'b0;
            end

            if ((temp_gate_count < 1) ||
                (temp_gate_count > 16)) begin

                $display("ERROR: Gate count must be between 1 and 16.");
                config_valid = 1'b0;

            end

            if ((temp_qubits >= 1) && (temp_qubits <= 4)) begin

                if ((temp_initial_state < 0) ||
                    (temp_initial_state >= (1 << temp_qubits))) begin

                    $display("ERROR: Invalid initial state.");
                    config_valid = 1'b0;

                end

            end

        end

        // =============================================
        // READ AND VALIDATE GATE INSTRUCTIONS
        // Format: Gate_Type Target Control
        // =============================================

        if (config_valid) begin

            for (i = 0; i < temp_gate_count; i = i + 1) begin

                read_data_line(
                    file_handle,
                    gate_types[i],
                    gate_targets[i],
                    gate_controls[i],
                    scan_count
                );

                if (scan_count != 3) begin

                    $display(
                        "ERROR: Invalid or missing gate line %0d",
                        i + 1
                    );

                    config_valid = 1'b0;

                end

                if (scan_count == 3) begin

                    if ((gate_types[i] < 0) ||
                        (gate_types[i] > 4)) begin

                        $display(
                            "ERROR: Invalid gate type at gate %0d",
                            i + 1
                        );

                        config_valid = 1'b0;

                    end

                    if ((gate_targets[i] < 0) ||
                        (gate_targets[i] >= temp_qubits)) begin

                        $display(
                            "ERROR: Invalid target at gate %0d",
                            i + 1
                        );

                        config_valid = 1'b0;

                    end

                    if (gate_types[i] == 4) begin

                        if ((gate_controls[i] < 0) ||
                            (gate_controls[i] >= temp_qubits)) begin

                            $display(
                                "ERROR: Invalid CNOT control at gate %0d",
                                i + 1
                            );

                            config_valid = 1'b0;

                        end

                        if (gate_controls[i] == gate_targets[i]) begin

                            $display(
                                "ERROR: CNOT control and target cannot be same."
                            );

                            config_valid = 1'b0;

                        end

                    end

                end

            end

        end

        $fclose(file_handle);

    end

    // =================================================
    // STOP IF CONFIGURATION IS INVALID
    // =================================================

    if (!config_valid) begin

        $display("");
        $display("CONFIGURATION FAILED.");
        $display("Simulation stopped.");

    end
    else begin

        // =============================================
        // DISPLAY USER CONFIGURATION
        // =============================================

        state_count = 1 << num_qubits;

        $display("");
        $display("================================================");
        $display("          USER CONFIGURATION ACCEPTED");
        $display("================================================");

        $display("Number of qubits        = %0d", num_qubits);
        $display("Initial state (decimal) = %0d", initial_state);
        $display("Initial state (binary)  = %b", initial_state);
        $display("Number of gates         = %0d", gate_count);
        $display("Total basis states      = %0d", state_count);

        $display("");
        $display("GATE INSTRUCTION LIST");

        for (i = 0; i < gate_count; i = i + 1) begin

            $display(
                "Gate %0d: Type=%0d Target=q%0d Control=q%0d",
                i + 1,
                gate_types[i],
                gate_targets[i],
                gate_controls[i]
            );

        end

        // =============================================
        // RESET
        // =============================================

        $display("");
        $display("TEST 1: RESET");

        repeat (3) @(negedge clk);

        reset = 0;

        $display("PASS: Reset released.");

        // =============================================
        // INITIALIZE QUANTUM STATE
        // =============================================

        $display("");
        $display("TEST 2: INITIAL STATE INITIALIZATION");

        @(negedge clk);
        initialize_start = 1;

        @(negedge clk);
        initialize_start = 0;

        timeout_count = 0;

        while ((initialize_done !== 1'b1) &&
               (timeout_count < 100)) begin

            @(negedge clk);
            timeout_count = timeout_count + 1;

        end

        if (initialize_done === 1'b1) begin

            $display("PASS: Initial state initialized.");

        end
        else begin

            $display("FAIL: Initialization timeout.");
            errors = errors + 1;

        end

        // =============================================
        // LOAD GATES
        // =============================================

        if (errors == 0) begin

            $display("");
            $display("TEST 3: LOADING GATE INSTRUCTIONS");

            for (i = 0; i < gate_count; i = i + 1) begin

                load_gate(
                    i,
                    gate_types[i],
                    gate_targets[i],
                    gate_controls[i]
                );

            end

        end

        // =============================================
        // EXECUTE QUANTUM CIRCUIT
        // =============================================

        if (errors == 0) begin

            $display("");
            $display("TEST 4: QUANTUM CIRCUIT EXECUTION");

            @(negedge clk);
            circuit_start = 1;

            @(negedge clk);
            circuit_start = 0;

            timeout_count = 0;

            while ((circuit_done !== 1'b1) &&
                   (circuit_error !== 1'b1) &&
                   (timeout_count < 1000)) begin

                @(negedge clk);
                timeout_count = timeout_count + 1;

            end

            if (circuit_done === 1'b1) begin

                execution_pass = 1'b1;

                $display("PASS: Circuit execution completed.");

            end
            else if (circuit_error === 1'b1) begin

                $display("FAIL: Circuit execution error.");
                errors = errors + 1;

            end
            else begin

                $display("FAIL: Circuit execution timeout.");
                errors = errors + 1;

            end

        end

        // =============================================
        // DISPLAY FINAL QUANTUM STATE
        // =============================================

        if ((execution_pass == 1'b1) && (errors == 0)) begin

            $display("");
            $display("================================================");
            $display("             FINAL QUANTUM STATE");
            $display("================================================");

            $display("Index | Real Q2.14 | Imag Q2.14");
            $display("-----------------------------------------------");

            for (i = 0; i < state_count; i = i + 1) begin

                result_read_address = i;
                #2;

                $display(
                    "%0d     | %0d          | %0d",
                    i,
                    result_real,
                    result_imag
                );

            end

        end

        // =============================================
        // FINAL RESULT
        // =============================================

        $display("");
        $display("================================================");
        $display("TOTAL ERRORS = %0d", errors);

        if ((errors == 0) && (execution_pass == 1'b1)) begin

            $display("FINAL RESULT: EXECUTION PASS");

        end
        else begin

            $display("FINAL RESULT: FAIL");

        end

        $display("================================================");

    end

    #10;
    $finish;

end

endmodule
