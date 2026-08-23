module event_eg1;
    event config_event;
    event data_event;

    initial begin : configuration_process
        $display("[%0t] Configuration Process: Starting configuration", $time);
        #5; // Simulate some configuration time
        $display("[%0t] Configuration Process: Configuration complete, triggering configuration event...", $time);
        -> config_event;
        wait(data_event.triggered);
        $display("[%0t] Configuration Process: Data event received, exiting", $time);
    end

    initial begin: data_process
        $display("[%0t] Data Process: Waiting for configuration event", $time);
        @config_event;
        $display("[%0t] Data Process: Configuration event received, starting data processing", $time);
        #10; // Simulate some data processing time
        $display("[%0t] Data Process: Data processing complete, triggering data event...", $time);
        -> data_event;
    end

    initial begin
        #30;
        $finish;
    end
endmodule