module basic_if_top_module;
    basic_if bus_instance();
    
    producer prod_inst(.intf(bus_instance));
    consumer cons_inst(.intf(bus_instance));

    initial begin
        bus_instance.rst_n = 0;
        bus_instance.clk = 0;
        #20 bus_instance.rst_n = 1;
        #100 $finish;
    end 

    always #5 bus_instance.clk = ~bus_instance.clk;
endmodule