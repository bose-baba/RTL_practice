interface axi_stream_if; // Interface for AXI Streaming protocol
  logic aclk;     // Clock signal
  logic aresetn;  // Reset signal (active low)
  logic [31:0] tdata;   // Data payload
  logic tvalid;   // Data valid signal (source to sink)
  logic tready;   // Data ready signal (sink to source)

  // Modport for a data source (producer/master) module
  modport source_port ( // 'source_port' is the name of this modport view
    output tdata, tvalid, // From source to interface (outputs from source's perspective)
    input  aclk, aresetn, tready // From interface to source (inputs to source's perspective)
  );

  // Modport for a data sink (consumer/slave) module
  modport sink_port (   // 'sink_port' is the name of this modport view
    input  tdata, tvalid, aclk, aresetn, // Inputs to sink from interface
    output tready                      // Output from sink to interface
  );

  // Modport for a passive monitor module (observes only)
  modport monitor_port ( // 'monitor_port' for passive observation
    input  aclk, aresetn, tdata, tvalid, tready // All signals are inputs for a monitor
  );
endinterface



