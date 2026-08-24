module fifo #(
    parameter int DATA_WIDTH = 8,
    parameter int FIFO_DEPTH = 16
) (
    input  logic                  clk,
    input  logic                  arst_n_i,

    // Input Interface
    input  logic [DATA_WIDTH-1:0] data_in_i,
    input  logic                  data_in_valid_i,
    output logic                  data_in_ready_o,  // Ready to accept data (!full)

    // Output Interface
    output logic [DATA_WIDTH-1:0] data_out_o,
    output logic                  data_out_valid_o, // Data output is valid (!empty)
    input  logic                  data_out_ready_i // Consumer ready to take output data
);

// Calculate memory address width
    localparam int ADDR_WIDTH = $clog2(FIFO_DEPTH);

    // Memory Array
    logic [DATA_WIDTH-1:0] mem [0:FIFO_DEPTH-1];

    // Extended Pointers (1 extra bit to distinguish full from empty)
    logic [ADDR_WIDTH:0] wr_ptr;
    logic [ADDR_WIDTH:0] rd_ptr;

    // Status Signals
    logic full;
    logic empty;

    // Output Ready/Valid handshake mappings
    assign data_in_ready_o  = arst_n_i && full? data_out_ready_i:1'b1 ;
    assign data_out_valid_o = !empty; 

    // Empty: Every bit (including MSB) matches exactly
    assign empty = (wr_ptr == rd_ptr);

    // Full: MSB differs (wrap-around), but address bits [ADDR_WIDTH-1:0] are equal
    assign full  = (wr_ptr[ADDR_WIDTH] != rd_ptr[ADDR_WIDTH]) && 
                   (wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0]);
    assign data_out_o <= mem[rd_ptr[ADDR_WIDTH-1:0]];

    //--------------------------------------------------------------------------
    // Write Logic
    //--------------------------------------------------------------------------
    // Valid write happens when input data is valid and FIFO is ready (!full)
    always_ff @(posedge clk or negedge arst_n_i) begin
        if (!arst_n_i) begin
            wr_ptr <= '0;
        end else if (data_in_valid_i && data_in_ready_o) begin
            mem[wr_ptr[ADDR_WIDTH-1:0]] <= data_in_i; // Write to actual memory array
            wr_ptr                      <= wr_ptr + 1'b1;
        end
    end

    //--------------------------------------------------------------------------
    // Read Logic
    //--------------------------------------------------------------------------
    // Valid read happens when output is requested and data is available (!empty)
    always_ff @(posedge clk or negedge arst_n_i) begin
        if (!arst_n_i) begin
            rd_ptr     <= '0;
            data_out_o <= '0;
        end else if (data_out_ready_i&& data_out_valid_o) begin
            rd_ptr     <= rd_ptr + 1'b1;
        end
    end

endmodule