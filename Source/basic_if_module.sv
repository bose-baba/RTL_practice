module producer (basic_if intf);
    always_ff @(posedge intf.clk or negedge intf.rst_n) begin
        if (!intf.rst_n) begin
            intf.data <= 8'h00;
            intf.valid <= 1'b0;
        end else begin
            intf.data <= intf.data + 1;
            intf.valid <= 1'b1;
        end
    end
endmodule

module consumer (basic_if intf);
    always_ff @(posedge intf.clk) begin
        if (intf.is_active()) begin
            $display("Received data: %h", intf.data);
        end
    end
endmodule