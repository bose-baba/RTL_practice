module axi_stream_data_source(axi_stream_if.source_port stream_intf); // Using 'source_port' modport
  // 'axi_stream_if.source_port' - specifies both interface type and modport view

  always_ff @(posedge stream_intf.aclk or negedge stream_intf.aresetn) begin
    if (!stream_intf.aresetn) begin
      stream_intf.tdata  <= 0;
      stream_intf.tvalid <= 0;
    end else begin
      stream_intf.tdata  <= stream_intf.tdata + 1;
      stream_intf.tvalid <= 1;
    end
  end
endmodule

module axi_stream_data_sink(axi_stream_if.sink_port stream_intf); // Using 'sink_port' modport
  always_ff @(posedge stream_intf.aclk) begin
    if (stream_intf.tvalid) begin
      $display("[%0t] Sink received data: 0x%08h", $time, stream_intf.tdata);
      stream_intf.tready <= 1; // Assert ready to accept data
    end else begin
      stream_intf.tready <= 0;
    end
  end
endmodule