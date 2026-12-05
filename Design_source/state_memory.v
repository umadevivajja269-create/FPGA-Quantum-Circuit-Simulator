
`timescale 1ns / 1ps

module state_memory #(
    parameter MAX_QUBITS = 4,
    parameter DATA_WIDTH = 16
)(
    input wire clk,

    // Memory write interface
    input wire write_enable,
    input wire [MAX_QUBITS-1:0] write_address,
    input wire signed [DATA_WIDTH-1:0] write_real_data,
    input wire signed [DATA_WIDTH-1:0] write_imag_data,

    // Read port 1
    input wire [MAX_QUBITS-1:0] read_address_a,
    output wire signed [DATA_WIDTH-1:0] read_real_data_a,
    output wire signed [DATA_WIDTH-1:0] read_imag_data_a,

    // Read port 2
    input wire [MAX_QUBITS-1:0] read_address_b,
    output wire signed [DATA_WIDTH-1:0] read_real_data_b,
    output wire signed [DATA_WIDTH-1:0] read_imag_data_b
);

    // Memory depth = 2^MAX_QUBITS
    localparam MEMORY_DEPTH = (1 << MAX_QUBITS);

    // Real and imaginary amplitude memories
    reg signed [DATA_WIDTH-1:0] real_memory
        [0:MEMORY_DEPTH-1];

    reg signed [DATA_WIDTH-1:0] imag_memory
        [0:MEMORY_DEPTH-1];

    // Write operation
    always @(posedge clk) begin

        if (write_enable) begin

            real_memory[write_address] <= write_real_data;

            imag_memory[write_address] <= write_imag_data;

        end

    end

    // Read operation - two independent read ports
    assign read_real_data_a = real_memory[read_address_a];
    assign read_imag_data_a = imag_memory[read_address_a];

    assign read_real_data_b = real_memory[read_address_b];
    assign read_imag_data_b = imag_memory[read_address_b];

endmodule
