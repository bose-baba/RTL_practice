interface apb_if (
    parameter int ADDR_WIDTH = 32,
    parameter int DATA_WIDTH = 32
) (
    input logic pclk;
    input logic presetn;
);

    logic [ADDR_WIDTH-1:0] paddr;
    logic                  psel;
    logic                  penable;
    logic                  pwrite;
    logic [DATA_WIDTH-1:0] pwdata;
    logic [DATA_WIDTH-1:0] prdata;
    logic                  pready;

    modport master (
        input  pclk;
        input  presetn;
        output paddr;
        output psel;
        output penable;
        output pwrite;
        output pwdata;
        input  prdata;
        input  pready;
    );

    modport slave (
        input   pclk;
        input   presetn;
        input   paddr;
        input   psel;
        input   penable;
        input   pwrite;
        input   pwdata;
        output  prdata;
        output  pready;
    );

    modport monitor (
        input  pclk;
        input  presetn;
        input  paddr;
        input  psel;
        input  penable;
        input  pwrite;
        input  pwdata;
        input  prdata;
        input  pready;
    );

    bit is_clock_edge_aligned;
    
    always @(posedge pclk) begin
    is_clock_edge_aligned <= 1'b0;
    #1;
    is_clock_edge_aligned <= 1'b1;
    end

    task automatic apply_reset (bit mode = 1); //mode = 1 (master) ; mode = 0 (slave)
        if (apply_reset) begin
            psel     <= '0;
            penable  <= '0;
            paddr    <= '0;
            pwrite   <= '0;
            pwdata   <= '0;
        end else begin 
            prdata   <= '0;
            pready   <= '0;
        end
    endtask

    task automatic do_transaction (input logic [ADDR_WIDTH-1:0] addr, 
                                   input logic [DATA_WIDTH-1:0] wdata, 
                                   output logic [DATA_WIDTH-1:0] rdata, 
                                   input logic write);
        
        wait (is_clock_edge_aligned);

        //SETUP PHASE
        psel    <= 1'b1;
        penable <= 1'b0;
        paddr   <= addr;
        pwrite  <= write;
        pwdata  <= wdata;
        
        //ACCESS PHASE
        @(posedge pclk);
        penable <= 1'b1;
        
        //WAIT FOR SLAVE
        do @(posedge clk); while (~pready);
        rdata = prdata;
        psel <= 1'b0;      
    endtask

    task automatic get_transaction (output logic [ADDR_WIDTH-1:0] addr,
                                    output logic [DATA_WIDTH-1:0] data,
                                    output logic write);
        do @(posedge clk); while (!(presetn === 1 && psel === 1 && penable === 0));
        do @(posedge clk); while (!(presetn === 1 && psel === 1 && penable === 1 && pready === 1));

        write = pwrite;
        addr  = paddr;
        data  = (write) ? pwdata : prdata;
    endtask

    task automatic write (input logic [ADDR_WIDTH-1:0] addr,
                          input logic [DATA_WIDTH-1:0] wdata);
        bit dummy_1;
        do_transaction (addr, wdata, dummy_1, '1);
    endtask

    task automatic read (input logic [ADDR_WIDTH-1:0] addr,
                         output logic [DATA_WIDTH-1:0] rdata);
        do_transaction (addr, '0, rdata, '0);
    endtask

endinterface