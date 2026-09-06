module top_axi_stream_example;
  axi_stream_if axi_stream_bus(); // Instantiate AXI-Stream interface

  axi_stream_data_source source_unit (.stream_intf(axi_stream_bus.source_port)); // Connect source using 'source_port' modport
  axi_stream_data_sink   sink_unit   (.stream_intf(axi_stream_bus.sink_port));   // Connect sink using 'sink_port' modport
  // A monitor could be connected using 'monitor_port' modport

  // Clock and reset generation
  initial begin
    axi_stream_bus.aresetn = 0;
    axi_stream_bus.aclk    = 0;
    #20 axi_stream_bus.aresetn = 1;
    #200 $finish;
  end
  always #5 axi_stream_bus.aclk = ~axi_stream_bus.aclk;
endmodule
